%%------------------------------------------------%%
%%  Engineer's & Master's Thesis Template         %%
%%  Copyleft by Artur M. Brodzki & Piotr Woźniak  %%
%%  Warsaw University of Technology, 2019-2022    %%
%%------------------------------------------------%%
%%  Modified by Arseni Lysak, 2026, for theses,   %%
%%  projects and reports at all WUT faculties:    %%
%%  English title-page commands, title pages set  %%
%%  as text instead of images, ragged bottom, no  %%
%%  declaration pages (they are submitted online  %%
%%  in USOS).                                     %%
%%  Based on https://github.com/ArturB/WUT-Thesis %%
%%  Licensed under GPL-3.0, see LICENSE.          %%
%%------------------------------------------------%%

\ProvidesClass{src/wut-thesis}

\LoadClass[
    12pt,
    twoside
]{mwart}
% mwart stretches the gaps between paragraphs so that every page ends
% at the same height. Leave the free space at the bottom instead.
\raggedbottom

%----------------------------
% Document class parameters
%----------------------------
\RequirePackage{kvoptions}
\SetupKeyvalOptions{
    family=wut/wut-thesis.cls,
    prefix=wut
}
\DeclareStringOption[5mm]{bindingoffset}
\DeclareStringOption[4mm]{footnoteindent}
\DeclareBoolOption[true]{hyphenation}
\ProcessKeyvalOptions*
% Hyphenation
\ifwuthyphenation
\else
    \tolerance=1
    \emergencystretch=\maxdimen
    \hyphenpenalty=10000
    \hbadness=10000
\fi
% Required by caption package
\setlength\abovecaptionskip{10\p@}
\setlength\belowcaptionskip{0\p@}
\long\def\@makecaption#1#2{%
  \vskip\abovecaptionskip
  \sbox\@tempboxa{#1: #2}%
  \ifdim \wd\@tempboxa >\hsize
    #1: #2\par
  \else
    \global \@minipagefalse
    \hb@xt@\hsize{\hfil\box\@tempboxa\hfil}%
  \fi
  \vskip\belowcaptionskip}

%---------------------
% Basic dependencies
%---------------------
\RequirePackage{amsmath}       % Basic mathematical typesetting
\RequirePackage{amssymb}       % Advanced math symbols
\RequirePackage{amsthm}        % Theorems typesetting
\RequirePackage{array}         % Advanced table column formats
\RequirePackage{enumitem}      % Itemize/enumrate
\RequirePackage{fancyhdr}      % Custom header/footer styles
\RequirePackage{fourier}       % Adobe Utopia font
\RequirePackage{graphicx}      % Enhanced images support
\RequirePackage{ifluatex}      % LuaTeX-specific options
\RequirePackage{kantlipsum}    % English kantian-style lipsum
\RequirePackage{lipsum}        % Lorem ipsum
\RequirePackage{listings}      % Code listings
\RequirePackage{longtable}     % Multi-page tables
\RequirePackage{multirow}      % Advanced table cells
\RequirePackage{setspace}      % Set space between lines
\RequirePackage{scrextend}     % Allows \addmargin environment
\RequirePackage{tablefootnote} % Table footnotes
\RequirePackage{tocloft}       % Custom ToC/LoF/LoT
\RequirePackage{url}           % URL-sensitive line breaks
\RequirePackage{xspace}        % Remove duplicated spaces

%----------------------------
% Parametrized dependencies
%----------------------------
% Bibliography in biber
\RequirePackage[
    backend=biber,
    style=ieee
]{biblatex}
% Custom figure and table captions
\RequirePackage[
    font=small,
    labelfont=bf,
    labelsep=period
]{caption}
% Custom footnote typesetting
\RequirePackage[
    hang
]{footmisc}
\setlength{\footnotemargin}{\wutfootnoteindent}
% A4 paper and margins
\RequirePackage[
    a4paper,
    left=25mm,
    right=25mm,
    top=25mm,
    bottom=25mm,
    bindingoffset=\wutbindingoffset
]{geometry}
% Clickable hyperlinks
\RequirePackage{hyperref}
\hypersetup{
    colorlinks,
    citecolor=black,
    filecolor=black,
    linkcolor=black,
    urlcolor=black
}
% Advanced interword spacing
\RequirePackage{microtype}

%----------------------------
% Fonts
%----------------------------
% The text font comes from the fourier package above
\RequirePackage[scaled=0.85]{beramono} % Monospace font for code
\newcommand{\@titlesans}{\fontencoding{T1}\fontfamily{qhv}\selectfont}
\newcommand{\@titleslab}{\fontencoding{T1}\fontfamily{RobotoSlab-TLF}\fontseries{m}\selectfont}
\newcommand{\@titleslablight}{\fontencoding{T1}\fontfamily{RobotoSlab-TLF}\fontseries{l}\selectfont}
% XeTeX, used by Oleafly and Tectonic, drops Polish letters with these fonts.
% Load OpenType versions of the same designs instead.
\RequirePackage{iftex}
\ifXeTeX
    \RequirePackage[no-math]{fontspec}
    \setmainfont{Erewhon}[
        Extension = .otf,
        UprightFont = *-Regular,
        BoldFont = *-Bold,
        ItalicFont = *-Italic,
        BoldItalicFont = *-BoldItalic
    ]
    \setmonofont{DejaVuSansMono}[
        Extension = .ttf,
        Scale = 0.85,
        BoldFont = *-Bold,
        ItalicFont = *-Oblique,
        BoldItalicFont = *-BoldOblique
    ]
    \newfontfamily{\@herosfont}{texgyreheros-regular.otf}[Ligatures=TeX]
    \newfontfamily{\@slabfont}{RobotoSlab-Regular.otf}[Ligatures=TeX]
    \newfontfamily{\@slablightfont}{RobotoSlab-Light.otf}[Ligatures=TeX]
    \renewcommand{\@titlesans}{\@herosfont}
    \renewcommand{\@titleslab}{\@slabfont}
    \renewcommand{\@titleslablight}{\@slablightfont}
\fi

%-----------------------
% LuaTeX specific code
%-----------------------
\ifluatex
    \RequirePackage[T1]{fontenc}
    \RequirePackage[utf8]{luainputenc}
    \RequirePackage{luacode}
    % In LuaTeX, we can prevent one-letter words
    % from beging at the end of the line.
    \begin{luacode}
    local debug = false
    local glyph_id = node.id "glyph"
    local glue_id  = node.id "glue"
    local hlist_id = node.id "hlist"

    local prevent_single_letter = function (head)
        while head do
            if head.id == glyph_id then
                if unicode.utf8.match(unicode.utf8.char(head.char),"%a") then     -- is a letter
                    if head.prev.id == glue_id and head.next.id == glue_id then   -- is one letter word

                        local p = node.new("penalty")
                        p.penalty = 10000

                        if debug then
                            local w = node.new("whatsit","pdf_literal")
                            w.data = "q 1 0 1 RG 1 0 1 rg 0 0 m 0 5 l 2 5 l 2 0 l b Q"
                            node.insert_after(head,head,w)
                            node.insert_after(head,w,p)
                        else
                            node.insert_after(head,head,p)
                        end
                    end
                end
            end
            head = head.next
        end
        return true
    end

    luatexbase.add_to_callback("pre_linebreak_filter",prevent_single_letter,"~")
    \end{luacode}
\fi

%----------------------
% Basic configuration
%----------------------
\setstretch{1.15}
\setlength{\parindent}{5mm}
\counterwithin{equation}{section}
\counterwithin{figure}{section}
\counterwithin{table}{section}
\setcounter{tocdepth}{3}
\setcounter{secnumdepth}{3}
% List formatting
\setlist[itemize,1]{topsep=2pt,label=\large$\bullet$, leftmargin=28pt}
\setlist[itemize,2]{topsep=2pt,leftmargin=18pt}
\setlist[itemize,3]{topsep=2pt,leftmargin=18pt}
\setlist[enumerate,1]{topsep=2pt,leftmargin=24pt}
\setlist[enumerate,2]{topsep=2pt,leftmargin=16pt}
\setlist[enumerate,3]{topsep=2pt,leftmargin=16pt}
% Section header formatting
\SetSectionFormatting{section}{0.5cm}{\FormatHangHeading{\Large}}{0.5cm}
\newif\if@thesis % Set by \bachelorthesis and \masterthesis
\let\oldsection\section
% In a thesis every numbered section (chapter) starts on a new page
\renewcommand{\section}{%
	\@ifstar
		{\thispagestyle{plain}\oldsection*}%
		{\if@thesis\clearpage\fi\thispagestyle{plain}\oldsection}%
}

%------------------
% Header & footer
%------------------
\fancypagestyle{plain}{
	\fancyhf{}
	\renewcommand{\headrulewidth}{0pt}
	\fancyfoot[LE,RO]{\thepage}
}
\fancypagestyle{headings}{
	\fancyhf{}
	\renewcommand{\headrulewidth}{1pt}
	\fancyheadoffset{0cm}
	\fancyhead[RO]{\nouppercase{\thesection.\hspace{8pt}\leftmark}}
	\fancyhead[LE]{\nouppercase{\thesection.\hspace{8pt}\leftmark}}
	\fancyfoot[LE,RO]{\thepage}
}
% Section number in header
\renewcommand{\sectionmark}[1]{
	\markboth{#1}{#1}
}

%---------------------
% Document language
%---------------------
\newcommand{\langpol}{
    \newcommand{\@lang}{pl}
    \usepackage[polish]{babel}
    \babelprovide[import]{english} % For the second abstract
    \usepackage{csquotes}

	\newtheorem{theorem}{Twierdzenie}
	\newtheorem{lemma}{Lemat}
	\newtheorem{corollary}{Wniosek}
	\newtheorem{definition}{Definicja}
	\newtheorem{axiom}{Aksjomat}
	\newtheorem{assumption}{Założenie}

	\AtBeginDocument{
		\renewcommand{\listfigurename}{Spis rysunków}
		\renewcommand{\listtablename}{Spis tabel}
		\renewcommand{\tablename}{Tabela}
	}
}
\newcommand{\langeng}{
    \newcommand{\@lang}{en}
    \usepackage[english]{babel}
    \babelprovide[import]{polish} % For the second abstract
    \usepackage{csquotes}

	\newtheorem{theorem}{Theorem}
	\newtheorem{lemma}{Lemma}
	\newtheorem{corollary}{Corollary}
	\newtheorem{definition}{Definition}
	\newtheorem{axiom}{Axiom}
	\newtheorem{assumption}{Assumption}

	\AtBeginDocument{
		\renewcommand{\listfigurename}{List of Figures}
		\renewcommand{\listtablename}{List of Tables}
		\renewcommand{\tablename}{Table}
	}
}

% \@bylang{Polish text}{English text}
\newcommand{\@bylang}[2]{%
    \ifnum \pdf@strcmp{\@lang}{pl} = 0 #1\else #2\fi
}

%-----------------
% Faculty
%-----------------
% \faculty{symbol}, with the symbol used in the WUT Organisational Regulations.
% Upper and lower case don't matter. Write WIS for WIŚ.
\newcommand{\faculty}[1]{%
    \lowercase{\def\@faculty{#1}}%
    \@ifundefined{@faculty@pl@\@faculty}{%
        \ClassError{wut-thesis}{Unknown faculty '#1'. Use one of:\MessageBreak
            WA, WAiNS, WBMiP, WCh, WE, WEiTI, WF, WGiK,\MessageBreak
            WIChiP, WIL, WIM, WIS, WMchtr, WMEiL, WMiNI,\MessageBreak
            WMT, WSiMR, WT, WZ, KNEiS}{}%
    }{}%
}

% {symbol}{Polish name, two lines}{English name, two lines}
\newcommand{\@declarefaculty}[5]{%
    \@namedef{@faculty@pl@#1}{{#2}{#3}}%
    \@namedef{@faculty@en@#1}{{#4}{#5}}%
}
\@declarefaculty{wa}{WYDZIAŁ}{ARCHITEKTURY}
    {FACULTY OF}{ARCHITECTURE}
\@declarefaculty{wains}{WYDZIAŁ ADMINISTRACJI}{I NAUK SPOŁECZNYCH}
    {FACULTY OF}{ADMINISTRATION AND SOCIAL SCIENCES}
\@declarefaculty{wbmip}{WYDZIAŁ BUDOWNICTWA,}{MECHANIKI I PETROCHEMII}
    {FACULTY OF CIVIL ENGINEERING,}{MECHANICS AND PETROCHEMISTRY}
\@declarefaculty{wch}{WYDZIAŁ}{CHEMICZNY}
    {FACULTY OF}{CHEMISTRY}
\@declarefaculty{we}{WYDZIAŁ}{ELEKTRYCZNY}
    {FACULTY OF}{ELECTRICAL ENGINEERING}
\@declarefaculty{weiti}{WYDZIAŁ ELEKTRONIKI}{I TECHNIK INFORMACYJNYCH}
    {FACULTY OF}{ELECTRONICS AND INFORMATION TECHNOLOGY}
\@declarefaculty{wf}{WYDZIAŁ}{FIZYKI}
    {FACULTY OF}{PHYSICS}
\@declarefaculty{wgik}{WYDZIAŁ}{GEODEZJI I KARTOGRAFII}
    {FACULTY OF}{GEODESY AND CARTOGRAPHY}
\@declarefaculty{wichip}{WYDZIAŁ INŻYNIERII}{CHEMICZNEJ I PROCESOWEJ}
    {FACULTY OF}{CHEMICAL AND PROCESS ENGINEERING}
\@declarefaculty{wil}{WYDZIAŁ}{INŻYNIERII LĄDOWEJ}
    {FACULTY OF}{CIVIL ENGINEERING}
\@declarefaculty{wim}{WYDZIAŁ}{INŻYNIERII MATERIAŁOWEJ}
    {FACULTY OF}{MATERIALS SCIENCE AND ENGINEERING}
\@declarefaculty{wis}{WYDZIAŁ}{INŻYNIERII ŚRODOWISKA}
    {FACULTY OF}{ENVIRONMENTAL ENGINEERING}
\@declarefaculty{wmchtr}{WYDZIAŁ}{MECHATRONIKI}
    {FACULTY OF}{MECHATRONICS}
\@declarefaculty{wmeil}{WYDZIAŁ MECHANICZNY}{ENERGETYKI I LOTNICTWA}
    {FACULTY OF}{POWER AND AERONAUTICAL ENGINEERING}
\@declarefaculty{wmini}{WYDZIAŁ MATEMATYKI}{I NAUK INFORMACYJNYCH}
    {FACULTY OF}{MATHEMATICS AND INFORMATION SCIENCE}
\@declarefaculty{wmt}{WYDZIAŁ MECHANICZNY}{TECHNOLOGICZNY}
    {FACULTY OF}{MECHANICAL AND INDUSTRIAL ENGINEERING}
\@declarefaculty{wsimr}{WYDZIAŁ SAMOCHODÓW}{I MASZYN ROBOCZYCH}
    {FACULTY OF AUTOMOTIVE AND}{CONSTRUCTION MACHINERY ENGINEERING}
\@declarefaculty{wt}{WYDZIAŁ}{TRANSPORTU}
    {FACULTY OF}{TRANSPORT}
\@declarefaculty{wz}{WYDZIAŁ}{ZARZĄDZANIA}
    {FACULTY OF}{MANAGEMENT}
\@declarefaculty{kneis}{KOLEGIUM NAUK}{EKONOMICZNYCH I SPOŁECZNYCH}
    {COLLEGE OF}{ECONOMICS AND SOCIAL SCIENCES}

% Header of the title page. If src/pl/header or src/en/header has an official
% graphic named after the faculty symbol (e.g. wmeil.pdf), it is used.
% Otherwise the name is set as text next to the university name and emblem,
% which are cut out of the wmeil.pdf header.
\newcommand{\@facultyheader}{%
    \IfFileExists{src/\@lang/header/\@faculty.pdf}%
        {\includegraphics[width=\textwidth]{src/\@lang/header/\@faculty.pdf}}%
        {\resizebox{\textwidth}{!}{\@textheader}}%
}
\newcommand{\@textheader}{%
    \setlength{\unitlength}{1bp}%
    \expandafter\expandafter\expandafter\@setfacultylines
        \csname @faculty@\@lang @\@faculty\endcsname
    % Dimensions of wmeil.pdf in bp: where the emblem starts, and the center
    % of the university name
    \@bylang{\def\@emblemx{345}\def\@namex{198.6}}{\def\@emblemx{398}\def\@namex{207}}%
    \begin{picture}(481.92,76.56)
        \put(0,46){\includegraphics[trim=0 46bp \dimexpr481.92bp-\@emblemx bp\relax{} 0, clip]
            {src/\@lang/header/wmeil.pdf}}
        \put(\@emblemx,0){\includegraphics[trim=\@emblemx bp 0 0 0, clip]
            {src/\@lang/header/wmeil.pdf}}
        \put(\@namex,24.56){\hbox to 0pt{\hss\usebox\@facultylinea\hss}}
        \put(\@namex,7.81){\hbox to 0pt{\hss\usebox\@facultylineb\hss}}
    \end{picture}%
}
% Set both lines with the widest letter spacing that still fits under the
% university name
\newsavebox{\@facultylinea}
\newsavebox{\@facultylineb}
\newcount\@spacing
\newcommand{\@setfacultylines}[2]{%
    \@spacing=\@bylang{300}{160}\relax
    \@whilenum\@spacing>0\do{%
        \sbox\@facultylinea{\@spaced{#1}}%
        \sbox\@facultylineb{\@spaced{#2}}%
        \@tempdima=\ifdim\wd\@facultylinea>\wd\@facultylineb
            \wd\@facultylinea\else\wd\@facultylineb\fi
        \ifdim\@tempdima>\@bylang{282}{376}bp
            \advance\@spacing by -10
        \else
            \@spacing=0
        \fi
    }%
}
\newcommand{\@widespaces}{\spaceskip=\dimexpr0.3em+0.0015em*\@spacing\relax}
\newcommand{\@spaced}[1]{%
    \@titleslab\fontsize{12bp}{12bp}\selectfont
    \ifXeTeX
        \addfontfeature{LetterSpace=\the\numexpr\@spacing/10\relax}%
        \@widespaces#1%
    \else
        \textls[\@spacing]{\@widespaces#1}%
    \fi
}

%--------------------------
% Title page - macros
%--------------------------
% Type of work, printed in large bold, e.g. "Intermediate Project".
% If not set, \maketitle falls back to a default for the chosen language.
\newcommand{\worktype}[1]{
    \def\@worktype{#1}
}
% Printed as "Institute of ..."
\newcommand{\institute}[1]{
    \def\@unit{\@bylang{Instytut}{Institute of} #1}
}
% Printed as it is, for other units: \department{Chair of ...}
\newcommand{\department}[1]{
    \def\@unit{#1}
}
% Free-text line under the type of work: field of study, laboratory or course
\newcommand{\fieldofstudy}[1]{
    \def\@fieldofstudy{#1}
}
\newcommand{\supervisor}[1]{
    \def\@supervisor{#1}
}
% Thesis: title in both languages, used instead of \title
\newcommand{\engtitle}[1]{
    \def\@engtitle{#1}
}
\newcommand{\poltitle}[1]{
    \def\@poltitle{#1}
}
% Thesis: type of thesis
\newcommand{\bachelorthesis}{
    \@thesistrue
    \def\@thesistype{\@bylang{Praca dyplomowa \\ inżynierska}{Bachelor's \\ diploma thesis}}
}
\newcommand{\masterthesis}{
    \@thesistrue
    \def\@thesistype{\@bylang{Praca dyplomowa \\ magisterska}{Master's \\ diploma thesis}}
}
% Thesis: lines that are left out if not set
\newcommand{\specialization}[1]{
    \def\@specialization{#1}
}
\newcommand{\studentid}[1]{
    \def\@studentid{#1}
}
\newcommand{\consultant}[1]{
    \def\@consultant{#1}
}

%------------------
% Title page
%------------------
\renewcommand{\maketitle}{
    \linespread{1.15}

    \thispagestyle{empty}
    \pagenumbering{gobble}

    \if@thesis
        \@thesistitlepage
    \else
        \@projecttitlepage
    \fi

    \pagenumbering{arabic}
    \setcounter{page}{1}
}

% Thesis title page: contents, order and font sizes follow annexes 1 and 4
% to Regulation no. 4/2022 of the WUT Rector. TeX Gyre Heros is a Helvetica
% clone. Roboto Slab replaces Adagio Slab, which is not freely available.
\newcommand{\@thesistitlepage}{
    \@bylang
        {\@ifundefined{@poltitle}{}{\let\@title\@poltitle}}
        {\@ifundefined{@engtitle}{}{\let\@title\@engtitle}}
    \begin{center}
        \@titlesans\fontsize{12}{16}\selectfont
        \@facultyheader \par
        \vspace{3em}
        \@ifundefined{@unit}{}{\@unit \par}
        \vspace{3em}
        {\@titleslablight\fontsize{43}{50}\selectfont \@thesistype \par}
        \vspace{2em}
        \@bylang{na kierunku}{in the field of study} \@fieldofstudy \par
        \@ifundefined{@specialization}{}{%
            \@bylang{w specjalności}{and specialisation} \@specialization \par}
        \vspace{4em}
        {\fontsize{14}{18}\selectfont \@title \par}
        \vspace{4em}
        {\fontsize{21}{26}\selectfont \@author \par}
        \vspace{0.5em}
        \@ifundefined{@studentid}{}{%
            \@bylang{numer albumu}{student record book number} \@studentid \par}
        \vspace{3em}
        \@bylang{promotor}{thesis supervisor} \par
        \@supervisor \par
        \@ifundefined{@consultant}{}{%
            \vspace{1em}
            \@bylang{konsultacje}{consultation} \par
            \@consultant \par}
        \vfill
        \@bylang{WARSZAWA}{WARSAW} \@date
    \end{center}
}

% Title page of intermediate projects and reports
\newcommand{\@projecttitlepage}{
    \@ifundefined{@worktype}{
        \ifnum \pdf@strcmp{\@lang}{pl} = 0
            \def\@worktype{Praca przejściowa}
        \else
            \def\@worktype{Intermediate Project}
        \fi
    }{}

    \begin{center}
        \@facultyheader \\
        \vspace{3em}
        \@ifundefined{@unit}{}{\@unit \\}
        \vspace{4em}
        {\Huge \textbf{\@worktype}} \\
        \vspace{2em}
        \@fieldofstudy \\
        \vspace{4em}
        \large \@title \\
        \vspace{4em}
        \LARGE \@author \\
        \normalsize
        \vspace{4em}
        \ifnum \pdf@strcmp{\@lang}{pl} = 0
            Opiekun projektu: \\
        \fi
        \ifnum \pdf@strcmp{\@lang}{en} = 0
            Project supervisor: \\
        \fi
        \@supervisor \\
        \vfill
        \ifnum \pdf@strcmp{\@lang}{pl} = 0
            WARSZAWA \@date
        \fi
        \ifnum \pdf@strcmp{\@lang}{en} = 0
            WARSAW \@date
        \fi
    \end{center}
}

%-------------------------
% Abstracts
%-------------------------
% One page each, single line spacing, with the title and \keywords{...}
\newcommand{\@abstractheading}[2]{%
    \clearpage
    \thispagestyle{plain}%
    \singlespacing
    \begin{center}\textbf{\large #1}\end{center}
    \vspace{1em}
    \noindent\textbf{#2.}\ \ignorespaces
}
% In the document language
\renewenvironment{abstract}{%
    \@abstractheading{\@title}{\@bylang{Streszczenie}{Abstract}}%
}{\clearpage}
% In the other language: English in Polish documents and vice versa
\newenvironment{secondabstract}{%
    \@bylang{\otherlanguage{english}}{\otherlanguage{polish}}%
    \def\@keywordsname{\@bylang{Keywords}{Słowa kluczowe}}%
    \@abstractheading{\@bylang{\@engtitle}{\@poltitle}}{\@bylang{Abstract}{Streszczenie}}%
}{\clearpage\endotherlanguage}
\newcommand{\@keywordsname}{\@bylang{Słowa kluczowe}{Keywords}}
\newcommand{\keywords}[1]{%
    \par\vspace{0.5cm}\noindent\textbf{\@keywordsname:} #1\par
}

%--------------------------
% Table of Contents setup
%--------------------------
\setlength{\cftbeforesecskip}{2pt}
\renewcommand{\cftsecfont}{\bf\normalsize}
\renewcommand{\cftsecpagefont}{\normalfont}
\renewcommand{\cftsecleader}{\cftdotfill{\cftsecdotsep}}
\renewcommand{\cftsecdotsep}{\cftdotsep}
% Room for two-digit chapter numbers
\AtBeginDocument{\if@thesis
    \addtolength{\cftsecnumwidth}{0.5em}
    \addtolength{\cftsubsecnumwidth}{0.5em}
    \addtolength{\cftsubsubsecnumwidth}{0.5em}
\fi}

%------------------------
% List of Figures setup
%------------------------
\renewcommand*\l@figure{\@dottedtocline{1}{0.5em}{2.75em}}
\newcommand{\listoffigurestoc}{
    \listoffigures
    \addcontentsline{toc}{section}{\listfigurename}
}

%-----------------------
% List of Tables setup
%-----------------------
\renewcommand*\l@table{\@dottedtocline{1}{0.5em}{2.75em}}
\newcommand{\listoftablestoc}{
    \listoftables
    \addcontentsline{toc}{section}{\listtablename}
}

%--------------------------
% Acronym list - macros
%--------------------------
\newcommand{\acronymlist}{
    \ifnum \pdf@strcmp{\@lang}{pl} = 0
        \section*{Wykaz symboli i skrótów}
    \fi
    \ifnum \pdf@strcmp{\@lang}{en} = 0
        \section*{List of Symbols and Abbreviations}
    \fi
}
\newcommand{\acronym}[2]{
    \par\noindent\hspace{0.4em}
    {\textbf{#1} -- #2}
}

%-------------------
% List of appendices
%-------------------
\newcommand{\nocontentsline}[3]{}
\newcommand{\tocless}[2]{%
    \bgroup\let\addcontentsline=\nocontentsline#1{#2}\egroup
}

\newcommand{\@appendixtitle}{
    \ifnum \pdf@strcmp{\@lang}{pl} = 0
        Załącznik
    \fi
    \ifnum \pdf@strcmp{\@lang}{en} = 0
        Appendix
    \fi
}

\let\standardappendix\appendix
\renewcommand\appendix[1]{%
    \if@thesis\clearpage\fi
    \refstepcounter{section}
    \tocless{\section*}{\@appendixtitle~\thesection.\hspace*{0.5em} #1}
    \addcontentsline{app}{subsection}{\hspace*{-1.1em}\thesection.\hspace*{0.5em} #1}
}

\newcommand\listofappendicestoc{
    \ifnum \pdf@strcmp{\@lang}{pl} = 0
        \section*{Spis załączników}\@starttoc{app}
    \fi
    \ifnum \pdf@strcmp{\@lang}{en} = 0
        \section*{List of Appendices}\@starttoc{app}
    \fi

    \standardappendix
}
