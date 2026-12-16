# WUT: Thesis, Intermediate Project & Report Template

LaTeX template for **Bachelor's and Master's theses**, **intermediate projects** (praca
przejściowa) and **course reports** at the Warsaw University of Technology. It works for
[all faculties](#faculties), in English and Polish.

It is a modified version of [WUT-Thesis](https://github.com/ArturB/WUT-Thesis) by Artur M. Brodzki
and Piotr Woźniak.

The template has three ready-to-use documents:

- `thesis.tex`: Bachelor's or Master's thesis
- `intermediate-project.tex`: intermediate project, one author
- `report.tex`: course report, by one student or a group

## 1. Open the template

### Option A: Overleaf (easiest, nothing to install)

Click one of these buttons. Overleaf creates a new project with the template.

[![Open the thesis in Overleaf](https://img.shields.io/badge/Open_in_Overleaf-Thesis-47A141?logo=overleaf&logoColor=white)](https://www.overleaf.com/docs?snip_uri=https%3A%2F%2Fgithub.com%2FArseni10Lk%2Fwut-template%2Freleases%2Flatest%2Fdownload%2Fwut-template.zip&engine=pdflatex&main_document=thesis.tex)
[![Open the intermediate project in Overleaf](https://img.shields.io/badge/Open_in_Overleaf-Intermediate_project-47A141?logo=overleaf&logoColor=white)](https://www.overleaf.com/docs?snip_uri=https%3A%2F%2Fgithub.com%2FArseni10Lk%2Fwut-template%2Freleases%2Flatest%2Fdownload%2Fwut-template.zip&engine=pdflatex&main_document=intermediate-project.tex)
[![Open the course report in Overleaf](https://img.shields.io/badge/Open_in_Overleaf-Course_report-47A141?logo=overleaf&logoColor=white)](https://www.overleaf.com/docs?snip_uri=https%3A%2F%2Fgithub.com%2FArseni10Lk%2Fwut-template%2Freleases%2Flatest%2Fdownload%2Fwut-template.zip&engine=pdflatex&main_document=report.tex)

### Option B: Oleafly on your computer (recommended)

[Oleafly](https://oleafly.com) is a free editor for Windows, macOS and Linux. It comes with its own
LaTeX compiler, so you don't have to install LaTeX separately, and your files stay on your computer.

1. [Download Oleafly](https://oleafly.com/#download) and install it.
2. **[Download the latest version of the template (ZIP)](https://github.com/Arseni10Lk/wut-template/releases/latest/download/wut-template.zip)**.
   You don't need a GitHub account, and you don't need to unzip the file.
3. In Oleafly, choose **Import → Existing project (.zip)** and select the ZIP.
4. Right-click the document you want to write (`thesis.tex`, `intermediate-project.tex` or
   `report.tex`) in the list of files and choose **Set as main document**.
5. Open that file and press **Ctrl+Enter** (macOS: **Cmd+Enter**). The PDF appears next to the text.
   The first time takes longer and needs an internet connection, because Oleafly downloads the LaTeX
   packages the template uses.

### Option C: TeXstudio on your computer

Choose this if you already use TeXstudio or need your own LaTeX installation.

**Install once:**

1. A LaTeX distribution:
   - Windows: [MiKTeX](https://miktex.org/download). The first time you compile, it asks to install
     missing packages. Click **Install**.
   - macOS: [MacTeX](https://www.tug.org/mactex/)
   - Ubuntu: run `sudo apt install texlive-full` in a terminal
2. [TeXstudio](https://www.texstudio.org/)

**Start a new document:**

1. **[Download the latest version (ZIP)](https://github.com/Arseni10Lk/wut-template/releases/latest/download/wut-template.zip)**.
   You don't need a GitHub account.
2. Unzip it (Windows: right-click it → **Extract All**). Keep the files together: the `src` and
   `img` folders must stay next to the `.tex` file.
3. In TeXstudio, open `thesis.tex`, `intermediate-project.tex` or `report.tex` with
   **File → Open**.
4. Press **F5** (Build & View). The PDF appears on the right. Press **F5** again whenever you want
   to update it.

**If something goes wrong:**

- Citations show up as bold names like **[lamport1994latex]** instead of numbers: press **F8**
  (builds the reference list) and then **F5** again.
- TeXstudio says `I found no \citation commands`: it is using BibTeX instead of Biber. Close and
  reopen the `.tex` file, or go to **Options → Configure TeXstudio → Build** and set
  **Default Bibliography Tool** to **Biber**.

### Option D: command line

Download and unzip the ZIP as in Option C, then run:

```bash
latexmk -pdf intermediate-project.tex
```

Older versions and a list of changes are on the
[Releases page](https://github.com/Arseni10Lk/wut-template/releases).

## 2. Fill in the title page

Near the top of the `.tex` file, below the `Title page` comment, replace the example text:

| Command | Printed as |
|---|---|
| `\faculty{...}` | Header with the university emblem and the name of your [faculty](#faculties) |
| `\langeng` / `\langpol` | Language of the document and title page |
| `\institute{...}` | "Institute of ..." / "Instytut ..." |
| `\department{...}` | Use it instead of `\institute` for other units. Printed as it is, e.g. `\department{Chair of ...}` |
| `\worktype{...}` | Type of work, large and bold. Defaults to "Intermediate Project" / "Praca przejściowa" |
| `\fieldofstudy{...}` | Free-text line under the type of work: field of study, laboratory or course name |
| `\title{...}` | Title |
| `\author{...}` | Name and student ID; separate group members with `\\` |
| `\supervisor{...}` | Supervisor, under "Project supervisor:" / "Opiekun projektu:" |

A thesis has no `\worktype` and `\title`. It uses these commands instead:

| Command | Printed as |
|---|---|
| `\bachelorthesis` / `\masterthesis` | "Bachelor's diploma thesis" / "Master's diploma thesis", or the Polish equivalent |
| `\engtitle{...}`, `\poltitle{...}` | Title in English and in Polish. Fill in both: one goes on the title page, the other above the second abstract |
| `\author{...}` | Name only |
| `\studentid{...}` | "student record book number ..." / "numer albumu ..." |
| `\specialization{...}` | "and specialisation ..." / "w specjalności ..."; delete the line if you have none |
| `\consultant{...}` | Consultant, optional |

### Faculties

Write the symbol of your faculty in `\faculty{...}`. Upper and lower case don't matter.

| Symbol | Faculty | Wydział |
|---|---|---|
| `WA` | Architecture | Architektury |
| `WAiNS` | Administration and Social Sciences | Administracji i Nauk Społecznych |
| `WBMiP` | Civil Engineering, Mechanics and Petrochemistry (Płock) | Budownictwa, Mechaniki i Petrochemii (Płock) |
| `WCh` | Chemistry | Chemiczny |
| `WE` | Electrical Engineering | Elektryczny |
| `WEiTI` | Electronics and Information Technology | Elektroniki i Technik Informacyjnych |
| `WF` | Physics | Fizyki |
| `WGiK` | Geodesy and Cartography | Geodezji i Kartografii |
| `WIChiP` | Chemical and Process Engineering | Inżynierii Chemicznej i Procesowej |
| `WIL` | Civil Engineering | Inżynierii Lądowej |
| `WIM` | Materials Science and Engineering | Inżynierii Materiałowej |
| `WIS` | Environmental Engineering | Inżynierii Środowiska |
| `WMchtr` | Mechatronics | Mechatroniki |
| `WMEiL` | Power and Aeronautical Engineering | Mechaniczny Energetyki i Lotnictwa |
| `WMiNI` | Mathematics and Information Science | Matematyki i Nauk Informacyjnych |
| `WMT` | Mechanical and Industrial Engineering | Mechaniczny Technologiczny |
| `WSiMR` | Automotive and Construction Machinery Engineering | Samochodów i Maszyn Roboczych |
| `WT` | Transport | Transportu |
| `WZ` | Management | Zarządzania |
| `KNEiS` | College of Economics and Social Sciences (Płock) | Kolegium Nauk Ekonomicznych i Społecznych (Płock) |

`WMEiL` and `WEiTI` use the original header graphics. For the other faculties the name is set in a
similar font. If you have the official header of your faculty as a PDF, save it as
`src/en/header/` or `src/pl/header/` + the symbol in lower case, e.g. `src/pl/header/wil.pdf`, and
it is used instead.

## 3. Write

- **Figures:** put the image file in the `img` folder and replace `example-plot.png` with its name,
  e.g. `\includegraphics[width=0.6\textwidth]{my-plot.png}`.
- **References:** add entries to `references.bib`. Google Scholar gives them ready-made: click
  **Cite** under a search result, then **BibTeX**, and paste the text into the file. Cite it in the
  text with `\cite{key}`, where `key` is the first word after `@article{` (or `@book{`, ...).
- **Code:** see the listings in the examples. MATLAB uses `style=Matlab-editor`, other languages
  use `style=code, language=Python` (or `C`, `C++`, `Java`, ...).

### Writing a thesis

`thesis.tex` follows the
[WUT editing guidelines for diploma theses](https://www.bip.pw.edu.pl/Wewnetrzne-akty-prawne/Dokumenty-Rektora-PW/Zarzadzenia-Rektora/2022/Zarzadzenie-nr-4-2022-Rektora-Politechniki-Warszawskiej-z-dnia-27-stycznia-2022-r)
(Regulation no. 4/2022): title page, order of the parts, two-sided A4 and page numbers on the outer
side. It differs in a few points that are only *recommended* there: the text is 12 pt serif instead
of 11 pt sans serif, the outer margin is 25 mm instead of 20 mm, captions are centered, and
references are listed in the order of citation. Your faculty may have additional requirements, so
check its website and ask your supervisor if in doubt.

- **Abstracts:** write one in each language, one page at most, between `\begin{abstract}` and
  `\end{abstract}`, and between `\begin{secondabstract}` and `\end{secondabstract}`.
- **Chapters:** each `\section{...}` is a chapter and starts on a new page.
- **Appendices:** start each one with `\appendix{Name of the appendix}`, at the end of the file.
- **Declarations:** the authorship declaration and the license for the university are not part of
  the file. You submit both online, in APD and USOSweb
  ([Regulation no. 3/2022](https://www.bip.pw.edu.pl/Wewnetrzne-akty-prawne/Dokumenty-Rektora-PW/Zarzadzenia-Rektora/2022/Zarzadzenie-nr-3-2022-Rektora-Politechniki-Warszawskiej-z-dnia-27-stycznia-2022-r)).

## Optional: nicer code highlighting with minted

The examples use `listings`, which works everywhere. To use [minted](https://ctan.org/pkg/minted)
instead:

1. In the preamble, remove the `%` in front of `\usepackage{minted}` and `\setminted{...}`.
2. Write code as `\begin{minted}{python} ... \end{minted}`.

On Overleaf this works as is. On your own computer minted needs Python and a separate LaTeX
installation (see Option C), because the compiler built into Oleafly doesn't support it. TeXstudio may
need `-shell-escape` added to the PdfLaTeX command (**Options → Configure TeXstudio → Commands**).

## Found a problem or have an idea?

Please [open an issue](https://github.com/Arseni10Lk/wut-template/issues/new/choose)
(you need a free GitHub account) and choose:

- **Bug report** if something doesn't compile or looks wrong. A short form asks which document you
  use, where you compile it, and what went wrong. Paste the error message or attach a screenshot:
  in Overleaf it's under the **Logs and output files** icon next to **Recompile**; in Oleafly it's
  under **Logs**; in TeXstudio the log panel at the bottom opens automatically when compiling fails.
- **Idea or question** for anything else.

## Files

| File | Purpose |
|---|---|
| `thesis.tex` | Bachelor's or Master's thesis |
| `intermediate-project.tex` | Intermediate project, single author |
| `report.tex` | Course report, one student or a group |
| `references.bib` | Bibliography (biblatex + biber, IEEE style) |
| `img/` | Your figures (contains an example plot) |
| `src/wut-thesis.cls` | Document class, like a general template |
| `src/{en,pl}/header/` | Header graphics used on the title page |

## Changes from WUT-Thesis

- All faculties are supported, not only MEiL and EiTI.
- Intermediate projects, course reports and student groups are supported.
- Commands and comments are in English. Polish-language documents (`\langpol`) are still supported.
- The type of work on the title page is text instead of an image, so it can be changed, searched and
  copied. Only the university name and emblem are still a graphic (for MEiL and EiTI also the name of
  the faculty).
- The declaration pages, which were embedded PDF forms, are gone, because both declarations are now
  submitted online.
- Pages are no longer stretched to the same height (`\raggedbottom`), which left large gaps between
  paragraphs.
- Appendices are lettered (Appendix A, Figure A.1), so their figures don't share numbers with the
  chapters.

## License

GPL-3.0, the same as WUT-Thesis; see [LICENSE](LICENSE). Documents you write with this template
are your own and are not covered by the GPL.

The Warsaw University of Technology logo and the faculty header PDFs in `src/` are university
materials, included as in WUT-Thesis. The GPL does not cover them.
