<div align="center">
  <a href="https://github.com/ravijo/Awesome-CV" title="AwesomeCV Documentation">
    <img alt="AwesomeCV" src="https://github.com/ravijo/Awesome-CV/raw/master/icon.png" width="140" height="140" />
  </a>
  
  <h1>Awesome CV</h1>
  
  <p>
    <strong>Professional LaTeX template for CV, Résumé, and Cover Letter</strong><br>
    With bibliography (<b>.bib</b>) support and Japanese language integration
  </p>
  
  <p>
    <a href="https://github.com/ravijo/Awesome-CV/actions/workflows/main.yml">
      <img alt="Build Status" src="https://github.com/ravijo/Awesome-CV/actions/workflows/main.yml/badge.svg" />
    </a>
    <a href="https://github.com/ravijo/Awesome-CV/blob/master/LICENCE">
      <img alt="License: LPPL 1.3c" src="https://img.shields.io/badge/license-LPPL%201.3c-blue.svg" />
    </a>
    <a href="https://raw.githubusercontent.com/ravijo/Awesome-CV/master/examples/cv.pdf">
      <img alt="Example CV" src="https://img.shields.io/badge/cv-pdf-green.svg" />
    </a>
    <a href="https://raw.githubusercontent.com/ravijo/Awesome-CV/master/examples/coverletter-pdf-green.svg" />
    </a>
  </p>
</div>

---

## 📋 Table of Contents

- [Overview](#overview)
- [Key Features](#key-features)
- [Preview](#preview)
- [Quick Start](#quick-start)
- [Installation](#installation)
- [Usage](#usage)
- [Japanese Language Support](#japanese-language-support)
- [Docker Usage](#docker-usage)
- [Environment](#environment)
- [Contributing](#contributing)
- [License & Support](#license--support)

---

<a name="overview"></a>
## 🎯 Overview

**Awesome CV** is a professional LaTeX template for creating polished CVs (Curriculum Vitae), Résumés, and Cover Letters. Inspired by [Fancy CV](https://www.sharelatex.com/templates/cv-or-resume/fancy-cv), it features clean, semantic markup that's easy to customize for your specific needs.

### What Makes This Fork Special?

This enhanced fork extends the original template with:

- **📚 Bibliography Support** - Integrated `.bib` file formatting for academic publications
- **🇯🇵 Japanese Language** - Full Japanese language support with multiple font options
- **🎓 Academic Icons** - Built-in icons for Google Scholar and ORCID profiles
- **🐳 Docker Support** - Build without installing TeX Live locally
- **🤖 ATS-Friendly PDFs** - The PDF text extracts exactly as printed (plain hyphens, small caps, no icon names, Japanese included), so applicant tracking systems and copy-paste read it correctly (see [ATS-Friendly Text](#ats-friendly-text))
- **📄 Word (DOCX) Output** - Generates an editable `.docx` alongside each CV PDF, with the same layout and embedded fonts (see [Word (DOCX) Version](#word-docx-version))

---

<a name="key-features"></a>
## ✨ Key Features

- **Professional Design** - Clean, modern layout that stands out
- **Easy Customization** - Semantic markup for straightforward editing
- **Multi-language** - Support for English, Japanese, and other languages
- **Bibliography Ready** - Seamlessly integrate your publications list
- **Multiple Formats** - Generate CV, résumé, or cover letter from one template
- **Docker Compatible** - No local TeX installation required
- **Open Source** - Free to use and modify under LPPL 1.3c license

---

<a name="preview"></a>
## 👀 Preview

### English Version

View the complete [English CV sample (PDF)](https://raw.githubusercontent.com/ravijo/Awesome-CV/master/examples/cv.pdf) | [English Cover Letter (PDF)](https://raw.githubusercontent.com/ravijo/Awesome-CV/master/examples/coverletter.pdf)

| Page 1 | Page 2 |
|:------:|:------:|
| [![CV Page 1](https://raw.githubusercontent.com/ravijo/Awesome-CV/master/examples/cv-0.jpg)](https://raw.githubusercontent.com/ravijo/Awesome-CV/master/examples/cv.pdf) | [![CV Page 2](https://raw.githubusercontent.com/ravijo/Awesome-CV/master/examples/cv-1.jpg)](https://raw.githubusercontent.com/ravijo/Awesome-CV/master/examples/cv.pdf) |

### Japanese Version

View the complete [Japanese CV sample (PDF)](https://raw.githubusercontent.com/ravijo/Awesome-CV/master/examples/cv-jp.pdf) | [Japanese Cover Letter (PDF)](https://raw.githubusercontent.com/ravijo/Awesome-CV/master/examples/coverletter-jp.pdf)

| CV Page 1 | CV Page 2 |
|:------:|:------:|
| [![CV Page 1](https://raw.githubusercontent.com/ravijo/Awesome-CV/master/examples/cv-jp-0.jpg)](https://raw.githubusercontent.com/ravijo/Awesome-CV/master/examples/cv-jp.pdf) | [![CV Page 2](https://raw.githubusercontent.com/ravijo/Awesome-CV/master/examples/cv-jp-1.jpg)](https://raw.githubusercontent.com/ravijo/Awesome-CV/master/examples/cv-jp.pdf) |

---

<a name="quick-start"></a>
## 🚀 Quick Start

1. **Clone the repository**
   ```bash
   git clone https://github.com/ravijo/Awesome-CV.git
   cd Awesome-CV
   ```

2. **Edit your information**
   - Modify `examples/cv.tex` with your details
   - Update sections in the `examples/` folder as needed

3. **Build your CV**
   ```bash
   xelatex -output-directory=examples examples/cv.tex
   ```
   The `xelatex` is included with TeX Live. For more info, please see [Installation](#installation).

4. **Find your PDF**
   - Your CV will be generated as `examples/cv.pdf`

---

<a name="installation"></a>
## 📦 Installation

### Requirements

- **TeX Live** (recommended) - Full LaTeX distribution
- **XeTeX** - Included with TeX Live
- **Fonts** - For obvious reasons
- **Git** - For cloning the repository
- **Python 3** with `pikepdf` and `fontTools` (`python3-pikepdf`, `python3-fonttools`) - Used by `make` to fix the PDF text layer; `python3-docx` as well for the DOCX version

TeX Live Installation is not required for Docker users. Please see [Docker Usage](#docker-usage).

### TeX Live Installation

**Ubuntu/Debian:**
```bash
sudo apt-get install texlive-full
```

**macOS (with Homebrew):**
```bash
brew install --cask mactex
```

**Windows:**
Download and install from [tug.org/texlive](https://www.tug.org/texlive/)

> **Note:** If you prefer not to install TeX Live, see the [Docker Usage](#-docker-usage) section below.

### Fonts Installation

**Ubuntu/Debian:**
```bash
sudo apt-get update
sudo apt-get install --yes \
    fonts-roboto \
    fonts-adobe-sourcesans3
```

> **Note:** If you prefer not to install fonts, see the [Docker Usage](#-docker-usage) section below.

---

<a name="usage"></a>
## 📝 Usage

### Basic Compilation

Navigate to your Awesome-CV directory and run:

```bash
xelatex -output-directory=examples examples/cv.tex
```

This generates `examples/cv.pdf`.

### Generating a Cover Letter

```bash
xelatex -output-directory=examples examples/coverletter.tex
```

This generates `examples/coverletter.pdf`.

### Build All Documents

Use the provided Makefile:

```bash
make
```

This will compile all example documents (CV and cover letter in both English and Japanese).

<a name="ats-friendly-text"></a>
### ATS-Friendly Text

Applicant tracking systems (ATS) read a PDF's text layer, not its appearance. Out of the box, XeLaTeX PDFs extract hyphens as non-breaking hyphens (U+2011), some small capitals in lowercase ("SENiOR ENGiNEER"), and Font Awesome icons as their names ("arrow-up-right-from-square"). Japanese fonts get no text map at all, so some readers cannot decode newer kanji.

`make` fixes this by running `scripts/fixpdftext.py` on every PDF after the last XeLaTeX pass. If you compile by hand, run it yourself:

```bash
python3 scripts/fixpdftext.py examples/cv.pdf
```

The class also helps:
- The header's contact items contain only their printed text, and a separator that falls where the line wraps disappears.
- Bullet points (`cvitems`, `cvparagraph`) are not hyphenated, so no word is split into two fragments.
- The PDF title includes your name ("Name - Curriculum Vitae", or your `\setpdftitle`).
- `\setbool{acvHeaderSocialUrls}{true}` prints GitHub/GitLab/Bitbucket/LinkedIn handles as `github.com/<id>` and `linkedin.com/in/<id>`, which resume parsers recognise as profile links.

To check a PDF, extract its text with both `pdftotext` (poppler) and `pdfminer`; one honours hidden ActualText and the other ignores it, and they should agree.

### Word (DOCX) Version

`make` also writes a `.docx` version of each CV next to its PDF (e.g. `examples/cv.docx`), using `scripts/cv2docx.py`. It is built from the same `.tex` sources and bibliography, uses the same layout, and embeds the fonts so it looks the same in Word on any machine. The text stays editable and readable by job portals.

To run it on its own, build the PDF first and run it before temporary files are cleaned (it needs the `.bbl` file biber writes):

```bash
python3 scripts/cv2docx.py examples/cv.tex
```

It requires `python3-docx` and `python3-fonttools` (included in the Docker image). Cover letters are PDF only. Japanese CVs (`ja` class option) use the standard Windows Japanese fonts (MS PGothic/MS Gothic) with black body text instead of embedding the template's fonts.

To turn a DOCX into a PDF, use `scripts/docx2pdf.sh` rather than Word's PDF export (Gmail flagged a Word-exported CV as a virus, while LibreOffice's export of the same file passed). It runs LibreOffice with the fonts from a Windows installation for that run only, so the layout matches Word:

```bash
scripts/docx2pdf.sh examples/cv-jp.docx            # writes examples/cv-jp.pdf next to it
scripts/docx2pdf.sh -o out/ -f a.docx b.docx       # other folder, overwrite existing PDFs
```

It finds the Windows `Fonts` folder on a mounted Windows partition or under WSL; set `WINDOWS_FONTS_DIR` to point elsewhere.

---

<a name="japanese-language-support"></a>
## 🇯🇵 Japanese Language Support

To create a Japanese CV, simply add the `ja` option to your document class:

```tex
\documentclass[11pt, a4paper, ja]{awesome-cv}
```

### Font Configuration

With `ja`, the header puts a full-width space between family and given name, and `\cvhonor` joins award and event with "、".

By default, the template uses "Harano Aji" fonts. You can customize the Japanese font:

```tex
% Use IPA fonts (classic/legacy)
\setjpfont{IPAMincho}{IPAGothic}

% Or use Noto fonts (if installed)
\setjpfont{Noto Serif CJK JP}{Noto Sans CJK JP}
```

### Example Files

Japanese examples are included in the repository:
- `examples/cv-jp.tex` - Japanese CV template
- `examples/coverletter-jp.tex` - Japanese cover letter template

---

<a name="docker-usage"></a>
## 🐳 Docker Usage

Build your documents using Docker without installing TeX Live.

### Quick Build

```bash
docker build -t texlive-custom .
```

```bash
docker run --rm \
  --user "$(id -u):$(id -g)" \
  -i \
  -w "/doc" \
  -v "$PWD":/doc \
  texlive-custom \
  make
```

This command:
- Mounts your current directory into the container
- Runs as your user (preserves file permissions)
- Executes the Makefile to build all documents
- Removes the container when finished

### Interactive Shell (for debugging)

For troubleshooting or manual compilation:

```bash
docker run --rm \
  --user "$(id -u):$(id -g)" \
  -it \
  -w "/doc" \
  -v "$PWD":/doc \
  texlive-custom \
  bash
```

Then compile manually inside the container:

```bash
xelatex -output-directory=examples examples/cv.tex
```

---

<a name="environment"></a>
## 🖥️ Environment

This template has been tested on:

| Component | Version                      |
|-----------|------------------------------|
| OS        | Ubuntu 24.04.3 LTS (64-bit)  |
| TeX Live  | 2025                         |
| XeTeX     | 3.141592653-2.6-0.999997     |
| Docker    | 28.2.2                       |

The template should work on other systems with compatible TeX Live installations.

---

<a name="contributing"></a>
## 🤝 Contributing

Contributions are welcome! To contribute:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

---

<a name="license--support"></a>
## 📄 License & Support

### License

This project is licensed under the **LaTeX Project Public License v1.3c**. See the [LICENSE](https://github.com/ravijo/Awesome-CV/blob/master/LICENCE) file for details.

### Support

- **Bug Reports:** [GitHub Issues](https://github.com/ravijo/Awesome-CV/issues)
- **Feature Requests:** [GitHub Issues](https://github.com/ravijo/Awesome-CV/issues)
- **Questions:** Check existing issues or open a new one

### Credits

- Original template by [posquit0](https://github.com/posquit0/Awesome-CV)
- This fork maintained by [ravijo](https://github.com/ravijo)
- Inspired by [Fancy CV](https://www.sharelatex.com/templates/cv-or-resume/fancy-cv)

---

<div align="center">
  <p>If you find this template helpful, please ⭐ star the repository!</p>
</div>
