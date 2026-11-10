#!/usr/bin/env python3
"""Fix the text layer of XeLaTeX PDFs so extracted text matches what is printed.

Applicant tracking systems, search and copy-paste read a PDF's text through
each font's ToUnicode map. xdvipdfmx builds those maps by inverting the font's
cmap and GSUB tables, which goes wrong for this class in three ways:

- the hyphen glyph is shared by U+002D, U+2010 and U+2011, and the inversion
  picks U+2011 (non-breaking hyphen), so "real-time" no longer matches
  "real-time";
- some small-cap glyphs come back lowercase (Source Sans 3's ``I.s`` becomes
  "i"), so small-caps text reads "SENiOR ENGiNEER";
- Font Awesome glyphs are reached by ligature from their names, so icons read
  as "arrow-up-right-from-square", "house-chimney", ...

CID-keyed Japanese fonts (HaranoAji) get no ToUnicode map at all, so readers
must know Adobe-Japan1 themselves; pdfminer, for one, misses newer kanji such
as 捗.

This rewrites the ToUnicode maps: hyphens map to U+002D, small-cap glyphs
(found by glyph name in the original font file) to their capital letter, and
icon glyphs to a space. CID-keyed fonts get a map from TeX Live's
Adobe-<Ordering>-UCS2 table, checked against the font's own cmap (see
pick_unicode). Readers that ignore ActualText (pdfminer, PDFBox) and those
that honour it (poppler, pdfium) then extract the same text. Fonts the script
cannot locate keep their small-cap mappings.

Usage: fixpdftext.py file.pdf [file.pdf ...]   (files are rewritten in place)
"""

import os
import re
import subprocess
import sys
import tempfile

import pikepdf
from fontTools.ttLib import TTFont

# Fonts whose glyphs are pictures, not text
ICON_FONT_RE = re.compile(r"FontAwesome|academicons", re.I)
# Glyph names of small capitals: "I.s", "a.sc", "A.smcp", "b.c2sc"
SMALLCAP_RE = re.compile(r"^([A-Za-z])\.(?:s|sc|smcp|c2sc)$")
HYPHENS = {"‐": "-", "‑": "-"}

_font_cache = {}


def find_font(psname):
    """The installed font with this PostScript name (fontconfig or TeX Live), or None."""
    if psname in _font_cache:
        return _font_cache[psname]
    font = None
    lookups = (["fc-match", "-f", "%{file}", f":postscriptname={psname}"],
               ["kpsewhich", f"{psname}.otf"], ["kpsewhich", f"{psname}.ttf"])
    for cmd in lookups:
        try:
            path = subprocess.run(cmd, capture_output=True, text=True).stdout.strip()
            if path:
                candidate = TTFont(path, lazy=True, fontNumber=0)
                if candidate["name"].getDebugName(6) == psname:
                    font = candidate
                    break
        except (OSError, KeyError):
            pass
    _font_cache[psname] = font
    return font


def font_glyph_names(psname):
    """Glyph order of the installed font with this PostScript name, or None."""
    font = find_font(psname)
    return font.getGlyphOrder() if font else None


def is_compat(cp):
    """CJK compatibility ideographs and half/full-width forms."""
    return 0xF900 <= cp <= 0xFAFF or 0xFF00 <= cp <= 0xFFEF or 0x2F800 <= cp <= 0x2FA1F


def cid_unicode_candidates(psname):
    """CID -> code points that the installed CID-keyed font maps to that glyph."""
    font = find_font(psname)
    if font is None:
        return {}
    out = {}
    for cp, glyph in font.getBestCmap().items():
        if glyph.startswith("cid") and glyph[3:].isdigit():
            out.setdefault(int(glyph[3:]), []).append(cp)
    return out


def pick_unicode(adobe, candidates):
    """Text for a CJK glyph: Adobe's mapping, unless it is a compatibility form
    and the font also maps a regular character to the glyph (e.g. the wave dash
    U+301C, which Adobe-Japan1-UCS2 gives as fullwidth tilde U+FF5E)."""
    if not candidates:
        return adobe
    if adobe is not None and len(adobe) == 1 and ord(adobe) in candidates and not is_compat(ord(adobe)):
        return adobe
    regular = [cp for cp in candidates if not is_compat(cp)]
    if regular:
        return chr(min(regular))
    return adobe if adobe is not None else chr(min(candidates))


def hexstr(text):
    return "".join(f"{b:02X}" for b in text.encode("utf-16-be"))


def parse_cmap(data):
    """CID -> text from a ToUnicode CMap (bfchar and bfrange sections)."""
    out = {}
    for block in re.findall(rb"beginbfchar(.*?)endbfchar", data, re.S):
        for src, dst in re.findall(rb"<([0-9A-Fa-f]+)>\s*<([0-9A-Fa-f]*)>", block):
            out[int(src, 16)] = bytes.fromhex(dst.decode()).decode("utf-16-be", "replace")
    for block in re.findall(rb"beginbfrange(.*?)endbfrange", data, re.S):
        for lo, hi, dst in re.findall(
                rb"<([0-9A-Fa-f]+)>\s*<([0-9A-Fa-f]+)>\s*(<[0-9A-Fa-f]*>|\[[^\]]*\])", block):
            lo, hi = int(lo, 16), int(hi, 16)
            if dst.startswith(b"["):
                items = re.findall(rb"<([0-9A-Fa-f]*)>", dst)
                for i, item in enumerate(items[: hi - lo + 1]):
                    out[lo + i] = bytes.fromhex(item.decode()).decode("utf-16-be", "replace")
            else:
                raw = bytearray(bytes.fromhex(dst[1:-1].decode()))
                for cid in range(lo, hi + 1):
                    out[cid] = bytes(raw).decode("utf-16-be", "replace")
                    # Increment the last byte, as the CMap spec defines
                    raw[-1] = (raw[-1] + 1) & 0xFF
    return out


def build_cmap(mapping):
    lines = [
        "/CIDInit /ProcSet findresource begin",
        "12 dict begin",
        "begincmap",
        "/CIDSystemInfo << /Registry (Adobe) /Ordering (UCS) /Supplement 0 >> def",
        "/CMapName /Adobe-Identity-UCS def",
        "/CMapType 2 def",
        "1 begincodespacerange",
        "<0000> <FFFF>",
        "endcodespacerange",
    ]
    items = sorted(mapping.items())
    for start in range(0, len(items), 100):
        chunk = items[start:start + 100]
        lines.append(f"{len(chunk)} beginbfchar")
        lines += [f"<{cid:04X}> <{hexstr(text)}>" for cid, text in chunk]
        lines.append("endbfchar")
    lines += ["endcmap", "CMapName currentdict /CMap defineresource pop", "end", "end", ""]
    return "\n".join(lines).encode("ascii")


def used_cids(descendant):
    """CIDs listed in a CIDFont's /W array (every glyph the subset uses)."""
    cids = set()
    w = descendant.get("/W")
    if w is None:
        return cids
    i = 0
    while i < len(w):
        first = int(w[i])
        if isinstance(w[i + 1], pikepdf.Array):
            cids.update(range(first, first + len(w[i + 1])))
            i += 2
        else:
            cids.update(range(first, int(w[i + 1]) + 1))
            i += 3
    return cids


def cid_to_gid(descendant):
    """CID -> GID function for a CIDFont (identity unless a CIDToGIDMap stream says otherwise)."""
    m = descendant.get("/CIDToGIDMap")
    if isinstance(m, pikepdf.Stream):
        data = m.read_bytes()
        return lambda cid: int.from_bytes(data[2 * cid:2 * cid + 2], "big") if 2 * cid + 1 < len(data) else cid
    return lambda cid: cid


_adobe_cmaps = {}


def adobe_to_unicode(ordering):
    """CID -> text for an Adobe character collection (e.g. Japan1), from TeX Live's CMaps."""
    if ordering not in _adobe_cmaps:
        mapping = None
        try:
            path = subprocess.run(
                ["kpsewhich", "-format=cmap", f"Adobe-{ordering}-UCS2"],
                capture_output=True, text=True, check=True).stdout.strip()
            with open(path, "rb") as f:
                mapping = parse_cmap(f.read())
        except (OSError, subprocess.CalledProcessError):
            mapping = None
        _adobe_cmaps[ordering] = mapping
    return _adobe_cmaps[ordering]


def embedded_cids(descendant):
    """CIDs present in an embedded CID-keyed CFF font program."""
    ff = descendant.get("/FontDescriptor", {}).get("/FontFile3")
    if ff is None:
        return set()
    from io import BytesIO
    from fontTools.cffLib import CFFFontSet
    cff = CFFFontSet()
    cff.decompile(BytesIO(ff.read_bytes()), None)
    top = cff.topDictIndex[0]
    if not hasattr(top, "ROS"):
        return set()
    return {int(name[3:]) for name in top.charset if name.startswith("cid")} | {0}


def fix_font(pdf, font):
    if font.get("/Subtype") != "/Type0":
        return False
    descendant = font.DescendantFonts[0]
    psname = str(font.BaseFont).lstrip("/").split("+", 1)[-1]
    psname = re.sub(r"-Identity-[HV]$", "", psname)
    tounicode = font.get("/ToUnicode")
    mapping = parse_cmap(tounicode.read_bytes()) if tounicode is not None else {}
    new = dict(mapping)

    info = descendant.get("/CIDSystemInfo", {})
    ordering = str(info.get("/Ordering", ""))
    if (tounicode is None and not ICON_FONT_RE.search(psname)
            and str(info.get("/Registry", "")) == "Adobe" and ordering not in ("", "Identity")
            and str(font.get("/Encoding")) in ("/Identity-H", "/Identity-V")):
        # CID-keyed fonts (e.g. Japanese) get no ToUnicode from xdvipdfmx;
        # readers must know the Adobe collection, and some miss newer CIDs
        table = adobe_to_unicode(ordering) or {}
        fontmap = cid_unicode_candidates(psname)
        for cid in embedded_cids(descendant):
            text = pick_unicode(table.get(cid), fontmap.get(cid))
            if text and text != "\ufffd":
                new[cid] = text
    elif ICON_FONT_RE.search(psname):
        for cid in set(mapping) | used_cids(descendant):
            new[cid] = " "
    elif tounicode is not None:
        for cid, text in mapping.items():
            if text in HYPHENS:
                new[cid] = HYPHENS[text]
        names = font_glyph_names(psname)
        if names:
            gid_of = cid_to_gid(descendant)
            for cid, text in mapping.items():
                gid = gid_of(cid)
                if gid < len(names):
                    m = SMALLCAP_RE.match(names[gid])
                    if m and len(text) == 1 and text.isalpha():
                        new[cid] = m.group(1).upper()

    if new == mapping or not new:
        return False
    font.ToUnicode = pdf.make_stream(build_cmap(new))
    return True


def fix_pdf(path):
    changed = 0
    with pikepdf.open(path) as pdf:
        seen = set()
        for page in pdf.pages:
            fonts = page.get("/Resources", {}).get("/Font", {})
            for font in fonts.values():
                key = font.objgen
                if key in seen:
                    continue
                seen.add(key)
                changed += fix_font(pdf, font)
        if not changed:
            return 0
        fd, tmp = tempfile.mkstemp(dir=os.path.dirname(os.path.abspath(path)), suffix=".pdf")
        os.close(fd)
        try:
            pdf.save(tmp, deterministic_id=True,
                     object_stream_mode=pikepdf.ObjectStreamMode.generate)
        except Exception:
            os.unlink(tmp)
            raise
    st = os.stat(path)
    os.replace(tmp, path)
    os.chmod(path, st.st_mode & 0o777)
    return changed


def main(argv):
    if len(argv) < 2:
        sys.exit(__doc__.strip().splitlines()[-1])
    for path in argv[1:]:
        n = fix_pdf(path)
        print(f"fixpdftext: {path}: {n} font map(s) fixed")


if __name__ == "__main__":
    main(sys.argv)
