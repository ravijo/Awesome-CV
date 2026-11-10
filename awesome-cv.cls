%% Start of file `awesome-cv.cls'.
% Awesome CV Class File
%
% This class has been downloaded from:
% https://github.com/posquit0/Awesome-CV
%
% Author:
% Claud D. Park <posquit0.bj@gmail.com>
% http://www.posquit0.com
%
% Updated By:
% Ravi P. Joshi <1439011+ravijo@users.noreply.github.com>
% http://ravijoshi.xyz/
%
% Notes:
% 1) This class file defines the structure and layout of the template file (cv.tex, resume.tex).
% 2) It has been written in such a way that under most circumstances you
% should not need to edit it.
%
% Class license:
% LPPL v1.3c (http://www.latex-project.org/lppl)
%


%-------------------------------------------------------------------------------
%                Identification
%-------------------------------------------------------------------------------
\NeedsTeXFormat{LaTeX2e}[2020/10/01]
\ProvidesClass{awesome-cv}[2026/10/10 v1.6.2 Awesome Curriculum Vitae Class]


%-------------------------------------------------------------------------------
%                Class options
%-------------------------------------------------------------------------------
% Boolean for Japanese language support
\newif\if@japanese
\@japanesefalse

% Declare Japanese language option
\DeclareOption{ja}{\@japanesetrue}
\DeclareOption{japanese}{\@japanesetrue}

% Options for draft or final
\DeclareOption{draft}{\setlength\overfullrule{5pt}}
\DeclareOption{final}{\setlength\overfullrule{0pt}}
% Inherit options of article
\DeclareOption*{%
  \PassOptionsToClass{\CurrentOption}{article}
}
\ProcessOptions\relax
\LoadClass{article}


%-------------------------------------------------------------------------------
%                3rd party packages
%-------------------------------------------------------------------------------
% Needed for width arithmetic such as {\textwidth - \acvDateColumnWidth}
\RequirePackage{calc}
% Needed to make fixed length table
\RequirePackage{array}
\RequirePackage{tabularx}
% Page-breaking tabularx, for cvhonors
\RequirePackage{xltabular}
% Needed to handle list environment
\RequirePackage{enumitem}
% Needed to handle text alignment
\RequirePackage{ragged2e}
% Needed to configure page layout
\RequirePackage{geometry}
% Needed to make header & footer efficiently
\RequirePackage{fancyhdr}
% Needed to manage colors
\RequirePackage{xcolor}
% Needed to use \ifxetex-\else-\fi statement
\RequirePackage{ifxetex}
% Needed to use \if-\then-\else statement
\RequirePackage{xifthen}
% Needed to strip chars from telephone number
\RequirePackage{xstring}
% Needed to use a toolbox of programming tools
\RequirePackage{etoolbox}
% Needed to change line spacing in specific environment
\RequirePackage{setspace}
% Needed to manage fonts
\RequirePackage[quiet]{fontspec}
% Conditional Japanese language support
\if@japanese
  \RequirePackage{xeCJK}
  %
  % Define default Japanese fonts (Harano Aji)
  \newcommand*{\@cjkmainfont}{HaranoAjiMincho-Regular}
  \newcommand*{\@cjksansfont}{HaranoAjiGothic-Regular} 
  %
  % User-customizable command to set Japanese fonts
  % Usage: \setjpfont{<mincho/serif font>}{<gothic/sans font>}
  \newcommand*{\setjpfont}[2]{%
    \renewcommand*{\@cjkmainfont}{#1}%
    \renewcommand*{\@cjksansfont}{#2}%
  }
  %
  % Apply fonts and redefine date format at begin document
  \AtBeginDocument{%
    \setCJKmainfont{\@cjkmainfont}
    \setCJKsansfont{\@cjksansfont}
    \setCJKmonofont{\@cjksansfont}
    %
    % Redefine \today to display date in Japanese format
    \renewcommand{\today}{%
      {\number\year}年{\number\month}月{\number\day}日%
    }
  }
\fi
% Needed to manage math fonts
\RequirePackage{unicode-math}
% Reference last page for Page N of M type footers
\RequirePackage{lastpage}
% Needed to use icons from font-awesome
\RequirePackage{fontawesome6}
\RequirePackage{accsupp}
% Ligatures=TeX keeps LaTeX quoting/dash input (`` '' -- ---) working
\defaultfontfeatures{
  Ligatures=TeX,
  Renderer=HarfBuzz,
}
\setmainfont{Source Sans 3}[
  UprightFont=*,
  ItalicFont=* Italic,
  BoldFont=* Bold,
  BoldItalicFont=* Bold Italic,
  FontFace={l}{n}{Font=SourceSans3-Light.otf},
  FontFace={l}{it}{Font=SourceSans3-LightIt.otf},
]
\setsansfont{Source Sans 3}[
  UprightFont=*,
  ItalicFont=* Italic,
  BoldFont=* Bold,
  BoldItalicFont=* Bold Italic,
  FontFace={l}{n}{Font=SourceSans3-Light.otf},
  FontFace={l}{it}{Font=SourceSans3-LightIt.otf},
]
\newfontfamily\roboto{Roboto}[
  UprightFont=*,
  ItalicFont=* Italic,
  BoldFont=* Bold,
  BoldItalicFont=* Bold Italic,
  FontFace={l}{n}{Font=* Light},
  FontFace={l}{it}{Font=* Light Italic},
]
% Needed for the photo ID
\RequirePackage[skins]{tcolorbox}
% Needed to draw photo shapes
\RequirePackage{tikz}
\usetikzlibrary{backgrounds}
% Needed to deal a paragraphs
\RequirePackage{parskip}
% Needed for Google Scholar and ORCID icon
\RequirePackage{academicons}
% PDF author name and title
% Usage: \setpdfauthor{<name>} (default: \name{<first>}{<last>}), \setpdftitle{<title>}
\newcommand*{\setpdfauthor}[1]{\def\pdfauthorname{#1}}
\newcommand*{\setpdftitle}[1]{\def\pdftitlesubject{#1}}
\setpdftitle{Curriculum Vitae}
% Needed to deal hyperlink
\RequirePackage[hidelinks,unicode]{hyperref}
% Configure PDF author name and title
\AtEndPreamble{
  \ifdefined\pdfauthorname\else
    \ifdefined\@firstname\def\pdfauthorname{\@firstname\space\@lastname}\else\def\pdfauthorname{}\fi
  \fi
  \hypersetup{
    % Name first, so the file is identifiable in viewers and ATS uploads
    pdftitle={{\ifx\pdfauthorname\empty\else\pdfauthorname{} - \fi\pdftitlesubject}},
    pdfauthor={{\pdfauthorname}},
    pdfsubject={{\pdftitlesubject}},
    pdfkeywords={}
  }
}
% Solves issues Warning: File `cv.out' has changed
\RequirePackage{bookmark}
% Boolean value to switch compact theme for cover letter
\newbool{acvCompactCoverLetter}
\setbool{acvCompactCoverLetter}{false}
\newbool{acvHeaderIsStart}
% Set true to print GitHub/GitLab/Bitbucket/LinkedIn handles as profile addresses
% (github.com/<id>, linkedin.com/in/<id>), which resume parsers recognise as links
\newbool{acvHeaderSocialUrls}
\setbool{acvHeaderSocialUrls}{false}


%-------------------------------------------------------------------------------
%                Configuration for layout
%-------------------------------------------------------------------------------
%% Page Layout
% Configure page margins with geometry
\geometry{left=2.0cm, top=1.5cm, right=2.0cm, bottom=2.0cm, footskip=.5cm}

%% Header & Footer
% Set offset to each header and footer
\fancyhfoffset{0em}
% Remove head rule
\renewcommand{\headrulewidth}{0pt}
% Clear all header & footer fields
\fancyhf{}
% Enable if you want to make header or footer using fancyhdr
\pagestyle{fancy}


%-------------------------------------------------------------------------------
%                Configuration for colors
%-------------------------------------------------------------------------------
% Gray-scale colors
\definecolor{white}{HTML}{FFFFFF}
\definecolor{black}{HTML}{000000}
\definecolor{darkgray}{HTML}{333333}
\definecolor{gray}{HTML}{5D5D5D}
\definecolor{lightgray}{HTML}{999999}
% Basic colors
\definecolor{green}{HTML}{C2E15F}
\definecolor{orange}{HTML}{FDA333}
\definecolor{purple}{HTML}{D3A4F9}
\definecolor{red}{HTML}{FB4485}
\definecolor{blue}{HTML}{6CE0F1}
% Text colors
\definecolor{darktext}{HTML}{414141}
\colorlet{text}{darkgray}
\colorlet{graytext}{gray}
\colorlet{lighttext}{lightgray}
\colorlet{sectiondivider}{gray}
\colorlet{lightdivider}{gray!30}
% Awesome colors
\definecolor{awesome-emerald}{HTML}{00A388}
\definecolor{awesome-skyblue}{HTML}{0395DE}
\definecolor{awesome-red}{HTML}{DC3522}
\definecolor{awesome-pink}{HTML}{EF4089}
\definecolor{awesome-orange}{HTML}{FF6138}
\definecolor{awesome-nephritis}{HTML}{27AE60}
\definecolor{awesome-concrete}{HTML}{95A5A6}
\definecolor{awesome-darknight}{HTML}{131A28}
\colorlet{awesome}{awesome-red}

% Boolean value to switch section color highlighting
\newbool{acvSectionColorHighlight}
\setbool{acvSectionColorHighlight}{true}

%-------------------------------------------------------------------------------
%                Configuration for fonts
%-------------------------------------------------------------------------------
\newcommand*{\headerfont}{\roboto\selectfont}
\newcommand*{\headerfontlight}{\roboto\fontseries{l}\selectfont}
\newcommand*{\footerfont}{\sffamily}
\newcommand*{\bodyfont}{\sffamily}
\newcommand*{\bodyfontlight}{\sffamily\fontseries{l}\selectfont}

%-------------------------------------------------------------------------------
%                Configuration for styles
%-------------------------------------------------------------------------------
% Configure styles for each CV elements
% For fundamental structures
\newcommand*{\headerfirstnamestyle}[1]{{\fontsize{32pt}{1em}\headerfontlight\color{graytext} #1}}
\newcommand*{\headerlastnamestyle}[1]{{\fontsize{32pt}{1em}\headerfont\bfseries\color{text} #1}}
\newcommand*{\headerpositionstyle}[1]{{\fontsize{7.6pt}{1em}\bodyfont\scshape\color{awesome} #1}}
\newcommand*{\headeraddressstyle}[1]{{\fontsize{8pt}{1em}\headerfont\itshape\color{lighttext} #1}}
\newcommand*{\headersocialstyle}[1]{{\fontsize{6.8pt}{1em}\headerfont\color{text} #1}}
\newcommand*{\headerquotestyle}[1]{{\fontsize{9pt}{1em}\bodyfont\itshape\color{darktext} #1}}
\newcommand*{\footerstyle}[1]{{\fontsize{8pt}{1em}\footerfont\scshape\color{lighttext} #1}}
\newcommand*{\sectionstyleface}[1]{{\fontsize{16pt}{1em}\bodyfont\bfseries #1}}
\newcommand*{\sectionstyle}[1]{%
  \def\@acvSectionTmp{#1}%
  \ifthenelse{\boolean{acvSectionColorHighlight}}{%
    \StrSplit{\@acvSectionTmp}{3}{\acvSectionStringAwesome}{\acvSectionStringPlain}%
      \color{awesome}\sectionstyleface{\acvSectionStringAwesome%
      \color{text}{\acvSectionStringPlain}}}%
      {\color{text}\sectionstyleface{\@acvSectionTmp}}}
\newcommand*{\subsectionstyle}[1]{{\fontsize{12pt}{1em}\bodyfont\scshape\textcolor{text}{#1}}}
\newcommand*{\paragraphstyle}{\fontsize{9pt}{1em}\bodyfontlight\upshape\color{text}}

% For elements of entry
\newcommand*{\entrytitlestyle}[1]{{\fontsize{10pt}{1em}\bodyfont\bfseries\color{darktext} #1}}
\newcommand*{\entrypositionstyle}[1]{{\fontsize{8pt}{1em}\bodyfont\scshape\color{graytext} #1}}
\newcommand*{\entrydatestyle}[1]{{\fontsize{8pt}{1em}\bodyfontlight\slshape\color{graytext} #1}}
\newcommand*{\entrylocationstyle}[1]{{\fontsize{9pt}{1em}\bodyfontlight\slshape\color{awesome} #1}}
\newcommand*{\descriptionstyle}[1]{{\fontsize{9pt}{1em}\bodyfontlight\upshape\color{text} #1}}

% For elements of subentry
\newcommand*{\subentrytitlestyle}[1]{{\fontsize{8pt}{1em}\bodyfont\mdseries\color{graytext} #1}}
\newcommand*{\subentrypositionstyle}[1]{{\fontsize{7pt}{1em}\bodyfont\scshape\color{graytext} #1}}
\newcommand*{\subentrydatestyle}[1]{{\fontsize{7pt}{1em}\bodyfontlight\slshape\color{graytext} #1}}
\newcommand*{\subentrylocationstyle}[1]{{\fontsize{7pt}{1em}\bodyfontlight\slshape\color{awesome} #1}}
\newcommand*{\subdescriptionstyle}[1]{{\fontsize{8pt}{1em}\bodyfontlight\upshape\color{text} #1}}

% For elements of honor
\newcommand*{\honortitlestyle}[1]{{\fontsize{9pt}{1em}\bodyfontlight\color{text} #1}}
\newcommand*{\honorpositionstyle}[1]{{\fontsize{9pt}{1em}\bodyfont\bfseries\color{darktext} #1}}
\newcommand*{\honordatestyle}[1]{{\fontsize{9pt}{1em}\bodyfont\color{graytext} #1}}
\newcommand*{\honorlocationstyle}[1]{{\fontsize{9pt}{1em}\bodyfontlight\slshape\color{awesome} #1}}

% For elements of skill
\newcommand*{\skilltypestyle}[1]{{\fontsize{10pt}{1em}\bodyfont\bfseries\color{darktext} #1}}
\newcommand*{\skillsetstyle}[1]{{\fontsize{9pt}{1em}\bodyfontlight\color{text} #1}}

% For elements of the cover letter
\newcommand*{\lettersectionstyleface}[1]{{\fontsize{14pt}{1em}\bodyfont\bfseries #1}}
\newcommand*{\lettersectionstyle}[1]{%
  \def\@acvLetterSectionTmp{#1}%
  \ifthenelse{\boolean{acvSectionColorHighlight}}{%
    \StrSplit{\@acvLetterSectionTmp}{3}{\acvLetterSectionStringAwesome}{\acvLetterSectionStringPlain}%
      \color{awesome}\lettersectionstyleface{\acvLetterSectionStringAwesome%
      \color{text}{\acvLetterSectionStringPlain}}}%
      {\color{text}\lettersectionstyleface{\@acvLetterSectionTmp}}}
\newcommand*{\recipientaddressstyle}[1]{{\fontsize{9pt}{1em}\bodyfont\scshape\color{graytext} #1}}
\newcommand*{\recipienttitlestyle}[1]{{\fontsize{11pt}{1em}\bodyfont\bfseries\color{darktext} #1}}
\newcommand*{\lettertitlestyle}[1]{{\fontsize{10pt}{1em}\bodyfontlight\bfseries\color{darktext} #1}}
\newcommand*{\letterdatestyle}[1]{{\fontsize{9pt}{1em}\bodyfontlight\slshape\color{graytext} #1}}
\newcommand*{\lettertextstyle}{\fontsize{10pt}{1.4em}\bodyfontlight\upshape\color{graytext}}
\newcommand*{\letternamestyle}[1]{{\fontsize{10pt}{1em}\bodyfont\bfseries\color{darktext} #1}}
\newcommand*{\letterenclosurestyle}[1]{{\fontsize{10pt}{1em}\bodyfontlight\slshape\color{lighttext} #1}}

% For location used in conference publication
\newcommand*{\conflocationstyle}[1]{{\fontsize{8pt}{1em}\bodyfontlight\slshape\color{awesome} #1}}

%-------------------------------------------------------------------------------
%                Commands for personal information
%-------------------------------------------------------------------------------
% Define photo ID
% Usage: \photo[circle|rectangle,edge|noedge,left|right]{<path-to-image>}
\newcommand{\photo}[2][circle,edge,left]{%
  \def\@photo{#2}
  \@for\tmp:=#1\do{%
    \ifthenelse{\equal{\tmp}{circle} \or \equal{\tmp}{rectangle}}%
      {\let\@photoshape\tmp}{}%
    \ifthenelse{\equal{\tmp}{edge} \or \equal{\tmp}{noedge}}%
      {\let\@photoedge\tmp}{}%
    \ifthenelse{\equal{\tmp}{left} \or \equal{\tmp}{right}}%
      {\let\@photoalign\tmp}{}%
  }%
}
\def\@photoshape{circle}
\def\@photoedge{edge}
\def\@photoalign{left}

% Define writer's name
% Usage: \name{<firstname>}{<lastname>}
% Usage: \firstname{<firstname>}
% Usage: \lastname{<lastname>}
% Usage: \familyname{<familyname>}
\newcommand*{\name}[2]{\def\@firstname{#1}\def\@lastname{#2}}
\newcommand*{\firstname}[1]{\def\@firstname{#1}}
\newcommand*{\lastname}[1]{\def\@lastname{#1}}
\newcommand*{\familyname}[1]{\def\@lastname{#1}}
\def\@familyname{\@lastname}

% Define writer's address
% Usage: \address{<address>}
\newcommand*{\address}[1]{\def\@address{#1}}

% Define writer's position
% Usage: \position{<position>}
\newcommand*{\position}[1]{\def\@position{#1}}

% Defines writer's mobile (optional)
% Usage: \mobile{<mobile number>}
\newcommand*{\mobile}[1]{%
  \def\@mobile{#1}%
  \def\@teluri{tel:\@mobile}%
  % Strip unwanted characters
  \StrDel{\@teluri}{ }[\@teluri]%
  \StrDel{\@teluri}{-}[\@teluri]%
  \StrDel{\@teluri}{(}[\@teluri]%
  \StrDel{\@teluri}{)}[\@teluri]%
}

% Defines writer's WhatsApp (optional)
% Usage: \whatsapp{<mobile number>}
\newcommand*{\whatsapp}[1]{%
  \def\@whatsapp{#1}%
  \def\@wameuri{https://wa.me/\@whatsapp}%
  % Strip unwanted characters
  \StrDel{\@wameuri}{ }[\@wameuri]%
  \StrDel{\@wameuri}{+}[\@wameuri]%
  \StrDel{\@wameuri}{-}[\@wameuri]%
  \StrDel{\@wameuri}{(}[\@wameuri]%
  \StrDel{\@wameuri}{)}[\@wameuri]%
}

% Defines writer's email (optional)
% Usage: \email{<email address>}
\newcommand*{\email}[1]{\def\@email{#1}}

% Defines writer's date of birth (optional)
% Usage: \dateofbirth{<date>}
\newcommand*{\dateofbirth}[1]{\def\@dateofbirth{#1}}

% Defines writer's homepage (optional)
% Usage: \homepage{<url>}
\newcommand*{\homepage}[1]{%
  \def\@homepage{#1}%
  % Accept both bare host names and fully qualified URLs.
  \IfBeginWith{#1}{http://}{}{%
    \IfBeginWith{#1}{https://}{}{\edef\@homepage{https://#1}}}%
}

% Defines writer's github (optional)
% Usage: \github{<github-nick>}
\newcommand*{\github}[1]{\def\@github{#1}}

% Defines writer's gitlab (optional)
% Usage: \gitlab{<gitlab-nick>}
\newcommand*{\gitlab}[1]{\def\@gitlab{#1}}

% Defines writer's bitbucket (optional)
% Usage: \bitbucket{<bitbucket-nick>}
\newcommand*{\bitbucket}[1]{\def\@bitbucket{#1}}

% Defines writer's stackoverflow profile (optional)
% Usage: \stackoverflow{<so userid>}{<so username>}
%   e.g.https://stackoverflow.com/users/123456/sam-smith
%       would be \stackoverflow{123456}{sam-smith}
\newcommand*{\stackoverflow}[2]{\def\@stackoverflowid{#1}\def\@stackoverflowname{#2}}

% Defines writer's linked-in (optional)
% Usage: \linkedin{<linked-in-nick>}
\newcommand*{\linkedin}[1]{\def\@linkedin{#1}}

% Defines writer's orcid (optional)
% Usage: \orcid{<orcid-num>}
\newcommand*{\orcid}[1]{\def\@orcid{#1}}

% Defines writer's twitter (optional)
% Usage: \twitter{<twitter handle>}
\newcommand*{\twitter}[1]{\def\@twitter{#1}}

% Defines writer's x (formerly twitter) (optional)
% Usage: \x{<x account>}
\newcommand*{\x}[1]{\def\@x{#1}}

% Defines writer's Mastodon (optional)
% Usage: \mastodon{<instance>}{<mastodon-nick>}
\newcommand*{\mastodon}[2]{\def\@mastodoninstance{#1}\def\@mastodonname{#2}}

% Defines writer's resarchgate (optional)
% Usage: \researchgate{<researchgate-account>}
\newcommand*{\researchgate}[1]{\def\@researchgate{#1}}

% Defines writer's skype (optional)
% Usage: \skype{<skype account>}
\newcommand*{\skype}[1]{\def\@skype{#1}}

% Defines writer's reddit (optional)
% Usage: \reddit{<reddit account>}
\newcommand*{\reddit}[1]{\def\@reddit{#1}}

% Defines writer's xing (optional)
% Usage: \xing{<xing name>}
\newcommand*{\xing}[1]{\def\@xing{#1}}

% Defines writer's medium profile (optional)
% Usage: \medium{<medium account>}
\newcommand*{\medium}[1]{\def\@medium{#1}}

% Defines writer's kaggle (optional)
% Usage: \kaggle{<kaggle handle>}
\newcommand*{\kaggle}[1]{\def\@kaggle{#1}}

% Defines writer's Hackerrank (optional)
% Usage: \hackerrank{<Hackerrank profile name>}
\newcommand*{\hackerrank}[1]{\def\@hackerrank{#1}}

% Defines writer's Telegram (optional)
% Usage: \telegram{<Telegram username>}
\newcommand*{\telegram}[1]{\def\@telegram{#1}}

% Defines writer's google scholar profile (optional)
% Usage: \googlescholar{<googlescholar userid>}{<googlescholar username>}
% e.g.https://scholar.google.co.uk/citations?user=wpZDx1cAAAAJ
% would be \googlescholar{wpZDx1cAAAAJ}{Name-to-display-next-icon}
% If 'googlescholar-name' is not provided than it defaults to
% '\firstname \lastname'
\newcommand*{\googlescholar}[2]{%
  \def\@googlescholarid{#1}%
  \ifthenelse{\equal{#2}{}}{%
    \def\@googlescholarname{\@firstname~\@lastname}%
  }{%
    \def\@googlescholarname{#2}%
  }%
}

% Defines writer's extra information (optional)
% Usage: \extrainfo{<extra information>}
\newcommand*{\extrainfo}[1]{\def\@extrainfo{#1}}

% Defines writer's quote (optional)
% Usage: \quote{<quote>}
\renewcommand*{\quote}[1]{\def\@quote{#1}}

% Defines recipient's information (cover letter only)
% Usage: \recipient{<recipient name>}{<recipient address>}
% Usage: \recipientname{<recipient name>}
% Usage: \recipientaddress{<recipient address>}
\newcommand*{\recipient}[2]{\def\@recipientname{#1}\def\@recipientaddress{#2}}
\newcommand*{\recipientname}[1]{\def\@recipientname{#1}}
\newcommand*{\recipientaddress}[1]{\def\@recipientaddress{#1}}

% Defines the title for letter (cover letter only, optional)
% Usage: \lettertitle{<title>}
\newcommand*{\lettertitle}[1]{\def\@lettertitle{#1}}

% Defines the date for letter (cover letter only)
% Usage: \letterdate{<date>}
\newcommand*{\letterdate}[1]{\def\@letterdate{#1}}

% Defines a message of opening for letter (cover letter only)
% Usage: \letteropening{<message>}
\newcommand*{\letteropening}[1]{\def\@letteropening{#1}}

% Defines a message of closing for letter (cover letter only)
% Usage: \letterclosing{<message>}
\newcommand*{\letterclosing}[1]{\def\@letterclosing{#1}}

% Defines an enclosure for letter (cover letter only, optional)
% Usage: \letterenclosure[<enclosure name>]{<enclosure>}
\newcommand*{\letterenclname}[1][Enclosure]{\def\@letterenclname{#1}}
\letterenclname
\newcommand*{\letterenclosure}[2][]{%
  % if an optional argument is provided, use it to redefine \enclname
  \ifthenelse{\equal{#1}{}}{}{\def\@letterenclname{#1}}%
  \def\@letterenclosure{#2}%
}


%-------------------------------------------------------------------------------
%                Commands for extra
%-------------------------------------------------------------------------------
%% Define helper macros a user can change easily
% Header
\newcommand{\acvHeaderNameDelim}{\space}
% Japanese: a full-width space between family and given name, as usual in Japanese;
% unlike an interword space it is a real character, so it survives text extraction
\if@japanese\renewcommand{\acvHeaderNameDelim}{　}\fi
\newcommand{\acvHeaderAfterNameSkip}{.4mm}
\newcommand{\acvHeaderAfterPositionSkip}{.4mm}
\newcommand{\acvHeaderAfterAddressSkip}{-.5mm}
\newcommand{\acvHeaderIconSep}{\space}
\newcommand{\acvHeaderSocialSep}{\BeginAccSupp{ActualText={}}\quad\textbar\quad\EndAccSupp{}}
\newcommand{\acvHeaderAfterSocialSkip}{6mm}
\newcommand{\acvHeaderAfterQuoteSkip}{5mm}

% Others
\newcommand{\acvSectionTopSkip}{3mm}
\newcommand{\acvSectionContentTopSkip}{2.5mm}

% Table column widths
\newcommand{\acvDateColumnWidth}{4.5cm}
\newcommand{\acvHonorDateWidth}{1cm}
% Gap after a date that is wider than \acvHonorDateWidth (e.g. "2020年")
\newcommand{\acvHonorDateSep}{1em}
\newcommand{\acvHonorLocationWidth}{2.5cm}
% Space before/after a cvhonors table (replaces the center environment's \topsep)
\newcommand{\acvHonorsTopSkip}{7.75pt}
\newcommand{\acvHonorsBottomSkip}{1.03pt}
\newlength{\cvskillwidth}
% Header dimensions are reused by \makecvheader, which may be called more
% than once in a document (for example, for separate CV sections).
\newlength{\photodim}
\newlength{\headertextwidth}
\newlength{\headerphotowidth}

%-------------------------------------------------------------------------------
%                Commands for utilities
%-------------------------------------------------------------------------------
% Use to align an element of tabular table
\renewcommand{\tabularxcolumn}{p}
\newcolumntype{L}[1]{>{\raggedright\let\newline\\\arraybackslash\hspace{0pt}}m{#1}}
\newcolumntype{C}[1]{>{\centering\let\newline\\\arraybackslash\hspace{0pt}}m{#1}}
\newcolumntype{R}[1]{>{\raggedleft\let\newline\\\arraybackslash\hspace{0pt}}m{#1}}
\newcolumntype{J}[1]{>{\raggedright\let\newline\\\arraybackslash\hspace{0pt}}p{#1}}
\newcolumntype{K}[1]{>{\raggedleft\let\newline\\\arraybackslash\hspace{0pt}}p{#1}}

% Use to draw horizontal line with specific thickness
\def\vhrulefill#1{\leavevmode\leaders\hrule\@height#1\hfill \kern\z@}

% Use to execute conditional statements by checking empty string
\newcommand*{\ifempty}[3]{\ifthenelse{\isempty{#1}}{#2}{#3}}

% Header item: icon + text. #1 is the item's plain-text description; it is not
% put into the PDF (as ActualText) any more, because readers that honour
% ActualText then extract something other than what is printed, and poppler
% drops some items altogether. Icons extract as spaces via scripts/fixpdftext.py.
\newcommand{\faAlt}[3]{%
  \mbox{#2\acvHeaderIconSep#3}%
}

% Render optional free-form header information using the same separator as
% the other social items. This is intentionally text-only so callers can
% supply their own formatting or links.
\newcommand*{\acv@headersocialbreak}{\\[\acvHeaderAfterSocialSkip]}
\newcommand*{\acvHeaderSocialItem}[1]{%
  \ifbool{acvHeaderIsStart}%
    {\setbool{acvHeaderIsStart}{false}}%
    % The separator is the only break point between items, and vanishes when
    % the line wraps there (no dangling "|" at a line end)
    {\discretionary{}{}{\mbox{\acvHeaderSocialSep}}}%
  #1%
}

%-------------------------------------------------------------------------------
%                Commands for elements of CV structure
%-------------------------------------------------------------------------------
% Define a header for CV
% Usage: \makecvheader
\newcommand*{\makecvheader}[1][C]{%
  \def\drawphoto{%
    \ifthenelse{\isundefined{\@photo}}{}{%
      \ifthenelse{\equal{\@photoshape}{circle}}%
        {\ifbool{acvCompactCoverLetter}{\setlength{\photodim}{1.0cm}}{\setlength{\photodim}{1.3cm}}}%
        {\ifbool{acvCompactCoverLetter}{\setlength{\photodim}{1.4cm}}{\setlength{\photodim}{1.8cm}}}%
      \ifthenelse{\equal{\@photoedge}{edge}}%
        {\def\@photoborder{darkgray}}%
        {\def\@photoborder{none}}%
      \begin{tikzpicture}%
        \node[\@photoshape, draw=\@photoborder, line width=0.3mm, inner sep=\photodim, fill overzoom image=\@photo] () {};
      \end{tikzpicture}
    }%
  }
  \ifthenelse{\isundefined{\@photo}}{
    \setlength{\headertextwidth}{\textwidth}
    \setlength{\headerphotowidth}{0cm}
  }{%
    \setlength{\headertextwidth}{0.76\textwidth}
    \setlength{\headerphotowidth}{0.24\textwidth}
  }%
  \begin{minipage}[c]{\headerphotowidth}%
    \ifthenelse{\equal{\@photoalign}{left}}{\raggedright\drawphoto}{}
  \end{minipage}
  \begin{minipage}[c]{\headertextwidth}
    \ifthenelse{\equal{#1}{L}}{\raggedright}{\ifthenelse{\equal{#1}{R}}{\raggedleft}{\centering}}
    \ifthenelse{\isundefined{\@homepage}}%
    {%
      \headerfirstnamestyle{\@firstname}\headerlastnamestyle{{}\acvHeaderNameDelim\@lastname}%
    }%
    {%
      \href{\@homepage}{\headerfirstnamestyle{\@firstname}\headerlastnamestyle{{}\acvHeaderNameDelim\@lastname}}%
    }%
    \\[\acvHeaderAfterNameSkip]%
    \ifthenelse{\isundefined{\@position}}{}{\headerpositionstyle{\@position\\[\acvHeaderAfterPositionSkip]}}%
    \ifthenelse{\isundefined{\@address}}{}{\headeraddressstyle{\@address\\[\acvHeaderAfterAddressSkip]}}%
    \headersocialstyle{%
      \setbool{acvHeaderIsStart}{true}%
      \ifthenelse{\isundefined{\@mobile}}{}{\acvHeaderSocialItem{\href{\@teluri}{\faAlt{tel:\@mobile}{\faMobile}{\@mobile}}}}%
      \ifthenelse{\isundefined{\@whatsapp}}{}{\acvHeaderSocialItem{\href{\@wameuri}{\faAlt{WhatsApp: \@whatsapp}{\faSquareWhatsapp}{\@whatsapp}}}}%
      \ifthenelse{\isundefined{\@email}}{}{\acvHeaderSocialItem{\href{mailto:\@email}{\faAlt{mailto:\@email}{\faEnvelope}{\@email}}}}%
      \ifthenelse{\isundefined{\@dateofbirth}}{}{\acvHeaderSocialItem{\faAlt{DoB: \@dateofbirth}{\faCakeCandles}{\@dateofbirth}}}%
      \ifthenelse{\isundefined{\@homepage}}{}{\acvHeaderSocialItem{\href{\@homepage}{\faAlt{homepage: \@homepage}{\faHouseChimney}{\@homepage}}}}%
      \ifthenelse{\isundefined{\@github}}{}{\acvHeaderSocialItem{\href{https://github.com/\@github}{\faAlt{GitHub: @\@github}{\faSquareGithub}{\ifbool{acvHeaderSocialUrls}{github.com/}{}\@github}}}}%
      \ifthenelse{\isundefined{\@gitlab}}{}{\acvHeaderSocialItem{\href{https://gitlab.com/\@gitlab}{\faAlt{GitLab: @\@gitlab}{\faGitlab}{\ifbool{acvHeaderSocialUrls}{gitlab.com/}{}\@gitlab}}}}%
      \ifthenelse{\isundefined{\@bitbucket}}{}{\acvHeaderSocialItem{\href{https://bitbucket.org/\@bitbucket}{\faAlt{BitBucket: @\@bitbucket}{\faBitbucket}{\ifbool{acvHeaderSocialUrls}{bitbucket.org/}{}\@bitbucket}}}}%
      \ifthenelse{\isundefined{\@stackoverflowid}}{}{\acvHeaderSocialItem{\href{https://stackoverflow.com/users/\@stackoverflowid}{\faAlt{StackOverflow: @\@stackoverflowname}{\faStackOverflow}{\@stackoverflowname}}}}%
      \ifthenelse{\isundefined{\@linkedin}}{}{\acvHeaderSocialItem{\href{https://www.linkedin.com/in/\@linkedin}{\faAlt{LinkedIn: /in/\@linkedin}{\faLinkedin}{\ifbool{acvHeaderSocialUrls}{linkedin.com/in/}{}\@linkedin}}}}%
      \ifthenelse{\isundefined{\@orcid}}{}{\acvHeaderSocialItem{\href{https://orcid.org/\@orcid}{\faAlt{OrcID: \@orcid}{\faOrcid}{\@orcid}}}}%
      \ifthenelse{\isundefined{\@twitter}}{}{\acvHeaderSocialItem{\href{https://twitter.com/\@twitter}{\faAlt{Twitter: @\@twitter}{\faTwitter}{\@twitter}}}}%
      \ifthenelse{\isundefined{\@x}}{}{\acvHeaderSocialItem{\href{https://x.com/\@x}{\faAlt{X: @\@x}{\faXTwitter}{\@x}}}}%
      \ifthenelse{\isundefined{\@mastodonname}}{}{\acvHeaderSocialItem{\href{https://\@mastodoninstance/@\@mastodonname}{\faAlt{Mastodon: \@mastodonname{}@\@mastodoninstance}{\faMastodon}{\@mastodonname}}}}%
      \ifthenelse{\isundefined{\@skype}}{}{\acvHeaderSocialItem{\faAlt{Skype: \@skype}{\faSkype}{\@skype}}}%
      \ifthenelse{\isundefined{\@reddit}}{}{\acvHeaderSocialItem{\href{https://www.reddit.com/user/\@reddit}{\faAlt{Reddit: /u/\@reddit}{\faReddit}{\@reddit}}}}%
      \ifthenelse{\isundefined{\@researchgate}}{}{\acvHeaderSocialItem{\href{https://www.researchgate.net/profile/\@researchgate}{\faAlt{ResearchGate: \@researchgate}{\faResearchgate}{\@researchgate}}}}%
      \ifthenelse{\isundefined{\@xing}}{}{\acvHeaderSocialItem{\href{https://www.xing.com/profile/\@xing}{\faAlt{Xing: \@xing}{\faSquareXing}{\@xing}}}}%
      \ifthenelse{\isundefined{\@medium}}{}{\acvHeaderSocialItem{\href{https://medium.com/@\@medium}{\faAlt{Medium: @\@medium}{\faMedium}{\@medium}}}}%
      \ifthenelse{\isundefined{\@kaggle}}{}{\acvHeaderSocialItem{\href{https://kaggle.com/\@kaggle}{\faAlt{Kaggle: \@kaggle}{\faKaggle}{\@kaggle}}}}%
      \ifthenelse{\isundefined{\@hackerrank}}{}{\acvHeaderSocialItem{\href{https://www.hackerrank.com/\@hackerrank}{\faAlt{HackerRank: \@hackerrank}{\faHackerrank}{\@hackerrank}}}}%
      \ifthenelse{\isundefined{\@telegram}}{}{\acvHeaderSocialItem{\href{https://t.me/\@telegram}{\faAlt{Telegram: \@telegram}{\faTelegram}{\@telegram}}}}%
      \ifthenelse{\isundefined{\@googlescholarid}}{}{\acvHeaderSocialItem{\href{https://scholar.google.com/citations?user=\@googlescholarid}{\faAlt{Google Scholar: \@googlescholarid}{\faGraduationCap}{\@googlescholarname}}}}%
      \ifthenelse{\isundefined{\@extrainfo}}{}{\acvHeaderSocialItem{\@extrainfo}}%
      % End the social line (after this style group closes) only if something was printed on it
      \ifbool{acvHeaderIsStart}{}{\aftergroup\acv@headersocialbreak}%
    }%
    \ifthenelse{\isundefined{\@quote}}%
      {}%
      {\headerquotestyle{\@quote\\}\vspace{\acvHeaderAfterQuoteSkip}}%
  \end{minipage}%
  \begin{minipage}[c]{\headerphotowidth}%
    \ifthenelse{\equal{\@photoalign}{right}}{\raggedleft\drawphoto}{}
  \end{minipage}
}

% Define a footer for CV
% Usage: \makecvfooter{<left>}{<center>}{<right>}
\newcommand*{\makecvfooter}[3]{%
  \fancyfoot{}
  \fancyfoot[L]{\footerstyle{#1}}
  \fancyfoot[C]{\footerstyle{#2}}
  \fancyfoot[R]{\footerstyle{#3}}
}

% Define a section for CV
% Usage: \cvsection{<section-title>}
\newcommand{\cvsection}[1]{%
  \pdfbookmark{#1}{cvsec:#1}
  \vspace{\acvSectionTopSkip}
  % \space: gap between the title and the divider rule
  {\sectionstyle{#1}\space
  \phantomsection
  \color{sectiondivider}\vhrulefill{0.9pt}}%
  % End the heading line, so content that follows without a blank line starts below it
  \par
  % Keep the heading with what follows: \nobreak here, and \@afterheading makes
  % LaTeX skip the break penalties that lists/tables would add before the content
  \nobreak\@afterheading
}

% Define a subsection for CV
% Usage: \cvsubsection{<subsection-title>}
\newcommand{\cvsubsection}[1]{%
  \vspace{\acvSectionContentTopSkip}
  \vspace{-3mm}
  \subsectionstyle{#1}
  \phantomsection
}

% Define a paragraph for CV
\newenvironment{cvparagraph}{%
  \vspace{\acvSectionContentTopSkip}
  \vspace{-3mm}
  \paragraphstyle
  % No hyphenation: a word split across lines extracts as two fragments
  \hyphenpenalty=10000
}{%
  \par
  \vspace{2mm}
}

% Define an environment for cventry
\newenvironment{cventries}{%
  \vspace{\acvSectionContentTopSkip}
  \begin{center}
}{%
  \end{center}
}
% Define an entry of cv information
% Usage: \cventry{<position>}{<title>}{<location>}{<date>}{<description>}
\newcommand*{\cventry}[5]{%
  \vspace{-2.0mm}
  \setlength\tabcolsep{0pt}
  \setlength{\extrarowheight}{0pt}
  \begin{tabular*}{\textwidth}{@{\extracolsep{\fill}} L{\textwidth - \acvDateColumnWidth} R{\acvDateColumnWidth}}
    \ifempty{#2#3}
      {\entrypositionstyle{#1} & \entrydatestyle{#4} \\}
      {\entrytitlestyle{#2} & \entrylocationstyle{#3} \\
      \entrypositionstyle{#1} & \entrydatestyle{#4} \\}
    \ifstrempty{#5}
      {}
      {\multicolumn{2}{L{\textwidth}}{\descriptionstyle{#5}} \\}
  \end{tabular*}%
}

% Define an environment for cvsubentry
\newenvironment{cvsubentries}{%
  \begin{center}
}{%
  \end{center}
}
% Define a subentry of cv information
% Usage: \cvsubentry{<position>}{<title>}{<date>}{<description>}
\newcommand*{\cvsubentry}[4]{%
  \setlength\tabcolsep{0pt}
  \setlength{\extrarowheight}{0pt}
  \begin{tabular*}{\textwidth}{@{\extracolsep{\fill}} L{\textwidth - \acvDateColumnWidth} R{\acvDateColumnWidth}}
    % Without a position the date goes on the title row
    \setlength\leftskip{0.2cm}%
    \subentrytitlestyle{#2} & \ifstrempty{#1}{\subentrydatestyle{#3}}{} \\
    \ifstrempty{#1}
      {}
      {\subentrypositionstyle{#1} & \subentrydatestyle{#3} \\}
    % \multicolumn must come first in its cell, so the test has to be expandable
    \ifstrempty{#4}
      {}
      {\multicolumn{2}{L{\textwidth}}{\subdescriptionstyle{#4}} \\}
  \end{tabular*}
}

% Define an environment for cvhonor
% Usage: \begin{cvhonors}[<location width>][<date width>]
% By default the location column shrinks to fit its widest entry (e.g. "Japan").
% The date column is at least <date width> and widens for longer dates (e.g. "2020年").
% Columns are top-aligned so the date/bullet sits on the first line of a wrapped entry.
\newlength{\acv@honordatewidth}
\newsavebox{\acv@honordatebox}
\newcommand*{\acv@honordate}[1]{%
  \sbox{\acv@honordatebox}{#1}%
  \ifdim\wd\acv@honordatebox<\acv@honordatewidth
    \makebox[\acv@honordatewidth][l]{\usebox{\acv@honordatebox}}%
  \else
    \usebox{\acv@honordatebox}\hspace{\acvHonorDateSep}%
  \fi}
\NewDocumentEnvironment{cvhonors}{O{} O{\acvHonorDateWidth} +b}{%
  \vspace{\acvSectionContentTopSkip}
  \vspace{-2mm}
  \setlength\tabcolsep{0pt}
  \setlength{\extrarowheight}{0pt}
  \setlength{\acv@honordatewidth}{#2}%
  % xltabular (tabularx + longtable): the table may break across pages between
  % rows, so a long list no longer jumps whole to the next page. The body is
  % collected as an argument (+b), so it ends with a literal \end{xltabular}.
  \setlength{\LTpre}{\acvHonorsTopSkip}%
  \setlength{\LTpost}{\acvHonorsBottomSkip}%
  % No break between a heading and the table's first row
  \specialLTpagebreak
  \ifthenelse{\equal{#1}{}}
    {\begin{xltabular}[l]{\textwidth}{l >{\raggedright\let\newline\\\arraybackslash\hspace{0pt}}X @{\hspace{1em}}r}#3\end{xltabular}}
    {\begin{xltabular}[l]{\textwidth}{l >{\raggedright\let\newline\\\arraybackslash\hspace{0pt}}X K{#1}}#3\end{xltabular}}%
  % Fixed gap below the table (\acvHonorsBottomSkip), independent of how deep the
  % last row's glyphs reach (Japanese fonts are deeper than Latin ones)
  \nointerlineskip
}{}
% Define a line of cv information(honor, award or something else)
% Additionally, field separator instead of comma can be given as an optional argument
% Usage: \cvhonor{<position>}{<title>}{<location>}{<date>}
\newcommand*{\acv@honorsep}{\if@japanese、\else,\space\fi}
\newcommand*{\cvhonor}[5][]{%
  \acv@honordate{\honordatestyle{#5}} &
  \honorpositionstyle{#2}%
  % A colon selects the title separator; other optional values are annotations
  % (e.g. "~by") that lead into the title, so no comma is added after them.
  % Without an option the separator is ", " (Japanese: "、").
  \ifthenelse{\equal{#1}{:}}{}{%
    \ifthenelse{\equal{#1}{}}{}{%
      {\fontsize{8pt}{1em}\bodyfontlight\color{text}#1}%
    }%
  }%
  \ifthenelse{\equal{#3}{}}{}{%
    {\ifthenelse{\equal{#1}{:}}{: }{\ifthenelse{\equal{#1}{}}{\acv@honorsep}{ }}\honortitlestyle{#3}}%
  } &
  \honorlocationstyle{#4} \\
}

% Define an environment for cvskill
\newenvironment{cvskills}{%
  \vspace{\acvSectionContentTopSkip}
  \vspace{-2.0mm}
    \setlength\tabcolsep{1ex}
    \setlength{\extrarowheight}{0pt}
    \tabularx{\textwidth}{r>{\raggedright\let\newline\\\arraybackslash\hspace{0pt}}X}
}{%
\endtabularx\par
}

% Define a line of cv information(skill)
% Usage: \cvskill{<type>}{<skillset>}
\newcommand*{\cvskill}[2]{%
  \skilltypestyle{#1} & \leavevmode\skillsetstyle{#2} \\
}

% Define an environment for cvitems(for cventry)
\newenvironment{cvitems}{%
  \vspace{-4.0mm}
  \begin{justify}
  % No hyphenation: a word split across lines extracts as two fragments
  \hyphenpenalty=10000
  \begin{itemize}[leftmargin=2ex, nosep, noitemsep]
    \setlength{\parskip}{0pt}
    \renewcommand{\labelitemi}{\bullet}
}{%
  \end{itemize}
  \end{justify}
  \vspace{1.0mm}
}


%-------------------------------------------------------------------------------
%                Commands for elements of Cover Letter
%-------------------------------------------------------------------------------
% Define an environment for cvletter
\newenvironment{cvletter}{%
  \lettertextstyle
}{%
}

% Define a section for the cover letter
% Usage: \lettersection{<section-title>}
\newcommand{\lettersection}[1]{%
  \par\addvspace{2.5ex}
  \phantomsection{}
  {\lettersectionstyle{#1}\space
  \color{sectiondivider}\vhrulefill{0.9pt}}%
  \par\nobreak\addvspace{0.4ex}
  \lettertextstyle
}

% Define a title of the cover letter
% Usage: \makelettertitle
\newcommand*{\makelettertitle}{%
  \ifbool{acvCompactCoverLetter}{}{\vspace{8.4mm}}
  \setlength\tabcolsep{0pt}
  \setlength{\extrarowheight}{0pt}
  \begin{tabular*}{\textwidth}{@{\extracolsep{\fill}} L{\textwidth - \acvDateColumnWidth} R{\acvDateColumnWidth}}
    \recipienttitlestyle{\@recipientname} & \letterdatestyle{\@letterdate}
  \end{tabular*}
  \begin{singlespace}
    \recipientaddressstyle{\@recipientaddress} \\\\
  \end{singlespace}
  \ifthenelse{\isundefined{\@lettertitle}}
    {}
    {\lettertitlestyle{\@lettertitle}  \vspace{-3mm} \\ {\color{lightdivider}\vhrulefill{0.9pt} \\ }}
  \hspace{-2pt}\lettertextstyle{\@letteropening}
}

% Define a closing of the cover letter
% Usage: \makeletterclosing
\newcommand*{\makeletterclosing}{%
  \vspace{3.4mm}
  \lettertextstyle{\@letterclosing} \\\\
  \letternamestyle{\@firstname\ \@lastname}
  \ifthenelse{\isundefined{\@letterenclosure}}
    {\\}
    {%
      \\\\\\
      \letterenclosurestyle{\@letterenclname: \@letterenclosure} \\
    }
}

%-------------------------------------------------------------------------------
%                Bibliography
%-------------------------------------------------------------------------------
\RequirePackage[
  sorting=ydnt,
  style=verbose,
  doi=true,
  isbn=true,
  url=true,
  eprint=true,
  backref=false,
  maxcitenames=3,
  maxbibnames=99,
  hyperref=true,
  block=none,
  backend=biber
]{biblatex}

% Keep each entry on one page: \acv@bibpar ends a line group inside an entry
% without allowing a page break there (the entry's parts are separate
% paragraphs and tables, so the penalties below alone do not hold them together)
\newcommand*{\acv@bibpar}{\par\nobreak}
% No page break between the bibliography heading and its first entry
% (\@beginparpenalty is the break penalty before the list starts)
\AtBeginBibliography{%
  \@beginparpenalty\@M
  \clubpenalty10000
  \@clubpenalty \clubpenalty
  \widowpenalty10000
  \interlinepenalty5000}

% Customized format, based on Fancy CV template created by Adrien Friggeri
\DeclareFieldFormat[article]{title}{#1\acv@bibpar}
\DeclareFieldFormat[inproceedings]{title}{#1\acv@bibpar}
\DeclareFieldFormat[misc]{title}{#1\acv@bibpar}
\DeclareFieldFormat[report]{title}{#1\acv@bibpar}
\DeclareFieldFormat[incollection]{title}{#1\acv@bibpar}

\newbibmacro*{doi+isbn+url}{%
  \iffieldundef{doi}%
  {%
    \iffieldundef{isbn}%
    {%
      \iffieldundef{url}%
      {}%
      {%
        \printfield{url}%
      }
    }{%
      \printfield{isbn}%
    }
  }
  {%
    \printfield{doi}%
  }
}

% Bibliography rows: the right column (location/year) takes its natural width and the
% left column fills the rest; rows are vertically centred as with the L/R column types.
\newcommand*{\acv@bibtablesetup}{%
  \setlength\tabcolsep{0pt}%
  \setlength{\extrarowheight}{0pt}%
  \renewcommand{\tabularxcolumn}[1]{m{##1}}%
}

\DeclareBibliographyDriver{article}{%
  \fontsize{9pt}{1em}\bodyfont\color{graytext}%
  \printfield{title}%
  \newblock%
  \printnames{author}%
  \acv@bibpar%
  \newblock%
  % Start the line before \color: a colour change in vertical mode is a
  % whatsit, after which a page break would be allowed again
  \leavevmode{%
    \fontsize{8pt}{1em}\bodyfontlight\color{graytext}%
    \usebibmacro{journal+issuetitle}%
    \setunit{\space}%
    \printfield{pages}%
    \newunit%
    \printlist{publisher}%
    \acv@bibpar%
    {%
      \acv@bibtablesetup
      \begin{tabularx}{\textwidth - 0.4cm}{>{\raggedright\let\newline\\\arraybackslash\hspace{0pt}}X @{\hspace{1em}} r}
        \usebibmacro{doi+isbn+url}%
          &%
        \printfield{year}%
      \end{tabularx}
    }
  }
  \par\vspace{0.3\baselineskip}
}

\DeclareBibliographyDriver{inproceedings}{%
  \fontsize{9pt}{1em}\bodyfont\color{graytext}%
  \printfield{title}%
  \newblock%
  \printnames{author}%
  \acv@bibpar%
  \newblock%
  % Start the line before \color: a colour change in vertical mode is a
  % whatsit, after which a page break would be allowed again
  \leavevmode{%
    \fontsize{8pt}{1em}\bodyfontlight\color{graytext}%
    \acv@bibtablesetup
    \begin{tabularx}{\textwidth - 0.4cm}{>{\raggedright\let\newline\\\arraybackslash\hspace{0pt}}X @{\hspace{1em}} r}
      \printfield{booktitle}%
        &%
      \conflocationstyle{\printlist{location}}\\%
      \usebibmacro{doi+isbn+url}%
        &%
      \printfield{year}%
    \end{tabularx}
  }
  \par\vspace{0.3\baselineskip}
}

\DeclareBibliographyDriver{incollection}{%
  \fontsize{9pt}{1em}\bodyfont\color{graytext}%
  \printfield{title}%
  \newblock%
  \printnames{author}%
  \acv@bibpar%
  \newblock%
  % Start the line before \color: a colour change in vertical mode is a
  % whatsit, after which a page break would be allowed again
  \leavevmode{%
    \fontsize{8pt}{1em}\bodyfontlight\color{graytext}%
    \printfield{booktitle}%
    \setunit{\addcomma\space}%
    \printfield{year}%
    \setunit{\addcomma\space}%
    \printlist{location}%
    \newunit%
  }
  \par\vspace{0.3\baselineskip}
}

\DeclareBibliographyDriver{misc}{%
  \fontsize{9pt}{1em}\bodyfont\color{graytext}%
  \printfield{title}%
  \newblock%
  \printnames{author}%
  \acv@bibpar%
  \newblock%
  % Start the line before \color: a colour change in vertical mode is a
  % whatsit, after which a page break would be allowed again
  \leavevmode{%
    \fontsize{8pt}{1em}\bodyfontlight\color{graytext}%
    \printfield{booktitle}%
    \setunit*{\addcomma\space}%
    \printfield{note}%
    \setunit*{\addcomma\space}%
    \printfield{year}%
    \setunit{\addcomma\space}%
    \printlist{location}%
    \newunit%
  }
  \par\vspace{0.3\baselineskip}
}

\DeclareBibliographyDriver{report}{%
  \fontsize{9pt}{1em}\bodyfont\color{graytext}%
  \printfield{title}%
  \newblock%
  \printnames{author}%
  \acv@bibpar%
  \newblock%
  % Start the line before \color: a colour change in vertical mode is a
  % whatsit, after which a page break would be allowed again
  \leavevmode{%
    \fontsize{8pt}{1em}\bodyfontlight\color{graytext}%
    \printfield{type}%
    \setunit{\space}%
    \printfield{number}%
    \setunit{\addcomma\space}%
    \printfield{year}%
    \newunit%
  }
  \par\vspace{0.3\baselineskip}
}

% Authors as "Given von Family Jr., ..." (no "and" before the last one)
\DeclareDelimFormat{multinamedelim}{\addcomma\space}
\DeclareDelimFormat{finalnamedelim}{\addcomma\space}
\DeclareNameFormat{author}{%
  \fontsize{9pt}{1em}\bodyfont%
  \nameparts{#1}%
  % name:delim prints \multinamedelim / \finalnamedelim before every name but the first
  \usebibmacro{name:delim}{\namepartgiven\namepartfamily}%
  \ifblank{\namepartgiven}{}{\namepartgiven\space}%
  \ifblank{\namepartprefix}{}{\namepartprefix\space}%
  \namepartfamily%
  % \isdot: the period of "Jr." is an abbreviation, so the comma before the next name stays
  \ifblank{\namepartsuffix}{}{\space\namepartsuffix\isdot}%
}
