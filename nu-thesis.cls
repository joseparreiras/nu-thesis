% =============================================================================
% Northwestern University TGS Dissertation Class
% =============================================================================
% This class provides formatting for Northwestern University dissertations
% according to TGS (The Graduate School) requirements.
%
% Version: 1.0
% Date: 2025/10/15
% Author: José Parreiras Antunes Neto
% =============================================================================

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{nu-thesis}[2025/10/15 v1.0 Northwestern TGS dissertation class]

% =============================================================================
% CLASS OPTIONS AND BASE SETUP
% =============================================================================

% Pass all options to the base report class
% Options: 12pt (default), oneside/twoside, draft/final
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{report}}
\ProcessOptions\relax

% Load base class with 12pt font size
\LoadClass[12pt]{report}

% =============================================================================
% REQUIRED PACKAGES
% =============================================================================

% Page geometry and spacing
\RequirePackage[letterpaper, left=1in, right=1in, top=1in,
bottom=1in, includehead, includefoot, heightrounded]{geometry}
\RequirePackage{setspace}

% Graphics and images
\RequirePackage{graphicx}

% Caption formatting
\RequirePackage[font=footnotesize,labelfont=bf]{caption}

% String manipulation
\RequirePackage{xstring}

% Table of contents formatting
\RequirePackage[titles]{tocloft}
\RequirePackage{tocvsec2}

% Chapter and section formatting
\RequirePackage[explicit]{titlesec}

% Hyperlinks and PDF features
\RequirePackage{hyperref}

% Appendices
\RequirePackage{appendix}

% Landscape pages
\RequirePackage{pdflscape}

% Headers and footers
\RequirePackage{fancyhdr}

% Utility macros
\RequirePackage{etoolbox}

% Input encoding
\RequirePackage{inputenc}

% Bibliography management
\RequirePackage[natbib,style=authoryear,backend=biber,citestyle=authoryear]{biblatex}

% Glossaries and acronyms
\RequirePackage[acronym,toc]{glossaries}

% Items and enumerate list customizations
\RequirePackage{enumitem}

% =============================================================================
% DOCUMENT FORMATTING
% =============================================================================

% Set double spacing for the entire document
\AtBeginDocument{\doublespacing}

% Configure headers and footers
\setlength{\headheight}{14.49998pt}
\pagestyle{fancy}
\fancyhf{}
\renewcommand{\headrulewidth}{0pt}
\fancyhead[R]{\thepage}

% Plain page style for chapter openings
\fancypagestyle{plain}{%
  \fancyhf{}
  \renewcommand{\headrulewidth}{0pt}
  \fancyhead[R]{\thepage}
}

% =============================================================================
% TABLE OF CONTENTS FORMATTING
% =============================================================================

% Chapter formatting in TOC
\renewcommand{\cftchapdotsep}{\cftdotsep}
\renewcommand{\cftchapfont}{\bfseries}
\renewcommand{\cftchappagefont}{}
\renewcommand{\cftchappresnum}{\chaptername\ }
\renewcommand{\cftchapaftersnum}{:}
\renewcommand{\cftchapnumwidth}{5em}

% Spacing after TOC entries
\renewcommand{\cftchapafterpnum}{\vskip\baselineskip}
\renewcommand{\cftsecafterpnum}{\vskip\baselineskip}
\renewcommand{\cftsubsecafterpnum}{\vskip\baselineskip}
\renewcommand{\cftsubsubsecafterpnum}{\vskip\baselineskip}

% =============================================================================
% HYPERREF CONFIGURATION
% =============================================================================

\hypersetup{
  colorlinks=true,
  linkcolor=black,
  citecolor=black,
  urlcolor=black,
  pdfborder={0 0 0}
}

% =============================================================================
% THESIS INFORMATION COMMANDS
% =============================================================================

% Basic thesis information
\newcommand{\thesisprogram}{}
\newcommand{\thesisschool}{Northwestern University}
\newcommand{\thesislocation}{EVANSTON, ILLINOIS}

% Degree field command
\makeatletter
\newcommand{\nu@thesisfield}{}
\newcommand{\degreefield}[1]{\gdef\nu@thesisfield{#1}}
\makeatother

% =============================================================================
% TITLE PAGE AND COPYRIGHT
% =============================================================================

% Custom title page for TGS requirements
\makeatletter
\renewcommand{\maketitle}{%
  \clearpage\thispagestyle{empty}% no page number
  {
    \begin{center}
      \begin{singlespace}%
        \vspace{5\baselineskip}%
        \MakeUppercase{\thesisschool}\\[0.6in]
        \@title\\[0.6in]
        A DISSERTATION\\[0.6in]
        SUBMITTED TO THE GRADUATE SCHOOL\\
        IN PARTIAL FULFILLMENT OF THE REQUIREMENTS\\[0.6in]
        for the degree\\[0.6in]
        DOCTOR OF PHILOSOPHY\\[0.6in]
        Field of~\nu@thesisfield\\[0.6in]
        By\\[1\baselineskip]
        \@author\\[0.6in]
        \thesislocation\\[0.6in]
        \@date\\[0.6in]
        \vfill
      \end{singlespace}
  \end{center}}%
}
\makeatother

% Copyright page
\makeatletter
\newcommand{\makecopyrightpage}{%
  \clearpage\thispagestyle{empty}% no page number
  \begin{center}
    \vspace*{5cm}
    $\copyright$ Copyright by, \@author \, \@date
    \\
    All Rights Reserved
    \vfill
  \end{center}
}
\makeatother

% =============================================================================
% FRONT MATTER ENVIRONMENTS
% =============================================================================

% Abstract environment
\renewenvironment{abstract}{%
  \clearpage
  \addcontentsline{toc}{chapter}{Abstract}
  \chapter*{Abstract}
}{% end abstract
}

% Acknowledgements environment
\newenvironment{acknowledgements}[1][Acknowledgments]{%
  \addcontentsline{toc}{chapter}{#1}%
  \clearpage
  \chapter*{#1}%
}{}

% =============================================================================
% TABLE OF CONTENTS AND LISTS
% =============================================================================

% Rename standard list names
\renewcommand\contentsname{Table of Contents}
\renewcommand\listfigurename{List of Figures}
\renewcommand\listtablename{List of Tables}

% List of figures
\newcommand{\makelistoffigures}{%
  \addcontentsline{toc}{chapter}{List of Figures}
  \begin{singlespace}
    \listoffigures
  \end{singlespace}
  \clearpage
}

% List of tables
\newcommand{\makelistoftables}{%
  \addcontentsline{toc}{chapter}{List of Tables}
  \begin{singlespace}
    \listoftables
  \end{singlespace}
  \clearpage
}

% Table of contents
\newcommand{\maketableofcontents}{%
  \begin{singlespace}
    \tableofcontents
  \end{singlespace}
  \currentpdfbookmark{Table of Contents}{TOC}%
  \clearpage
}

% =============================================================================
% CHAPTER AND SECTION FORMATTING
% =============================================================================

% Chapter title format
\titleformat{\chapter}[display]
{\normalfont\bfseries\filcenter}{\MakeUppercase\chaptername\ \thechapter}{0pt}{\MakeUppercase{#1}}
\titlespacing*{\chapter}
{0pt}{0pt}{30pt}

% Section title formats
\titleformat{\section}{\normalfont\bfseries}{\thesection}{1em}{#1}
\titleformat{\subsection}{\normalfont\bfseries}{\thesubsection}{1em}{#1}

% Set table of contents depth
\setcounter{tocdepth}{3}
\setcounter{secnumdepth}{3}

% =============================================================================
% SPECIAL ENVIRONMENTS
% =============================================================================

% Chapter abstract environment
\newenvironment{chapterabstract}{%
  \section*{Chapter Abstract}
  \begin{singlespace}
  }{
  \end{singlespace}
}

% =============================================================================
% SPACING REQUIREMENTS
% =============================================================================

% Single spacing for quotations as paragraphs
\renewenvironment{quote}{%
  \begin{singlespace}
  \list{}{\rightmargin\leftmargin}%
  \item\relax
}{%
  \endlist
  \end{singlespace}
}

% Single spacing for quotation environment
\renewenvironment{quotation}{%
  \begin{singlespace}
  \list{}{\listparindent 1.5em%
          \itemindent    \listparindent
          \rightmargin   \leftmargin
          \parsep        \z@ \@plus\p@}%
  \item\relax
}{%
  \endlist
  \end{singlespace}
}

% Single spacing for figure and table captions
\captionsetup{font=footnotesize,labelfont=bf,singlelinecheck=false}
\captionsetup[figure]{font=footnotesize,labelfont=bf,singlelinecheck=false}
\captionsetup[table]{font=footnotesize,labelfont=bf,singlelinecheck=false}

% Single spacing for itemize and enumerate lists
\setlist[itemize,enumerate,description]{
  parsep=0pt,
  itemsep=0pt,
  topsep=0pt,
  partopsep=0pt,
  leftmargin=*,
  before=\begin{singlespace},
  after=\end{singlespace}
}

\AtBeginEnvironment{table}{\singlespacing}
\AtBeginEnvironment{table*}{\singlespacing}
\AtBeginEnvironment{verbatim}{\singlespacing}
\AtBeginEnvironment{longtable}{\singlespacing}
\AtBeginEnvironment{figure}{\singlespacing}
\AtBeginEnvironment{figure*}{\singlespacing}

% Single spacing for footnotes
\renewcommand{\footnoterule}{%
  \kern-3\p@
  \hrule\@width.4\columnwidth
  \kern2.6\p@
}

% =============================================================================
% APPENDICES
% =============================================================================

% Appendix chapter command
\newcommand{\appendixchapter}[1]{%
  \refstepcounter{chapter}% advance chapter to get the next letter
  \chapter*{Appendix \thechapter: #1}% unnumbered heading
  \phantomsection% anchor for hyperref targets
  \addcontentsline{toc}{chapter}{Appendix \thechapter: #1}% ToC entry
}

% Single spacing for appendix lists and content
\newenvironment{appendixlist}{%
  \begin{singlespace}
  \begin{itemize}
}{%
  \end{itemize}
  \end{singlespace}
}

% =============================================================================
% BIBLIOGRAPHY AND GLOSSARIES
% =============================================================================

% Bibliography formatting
\newcommand{\makebibliography}{%
  \begin{singlespace}
    \setlength\bibitemsep{0.5\baselineskip}
    \printbibliography[title={References}]
  \end{singlespace}
}

% Abbreviations page
\newcommand{\makeabbreviationspage}{%
  \printglossary[type=acronym, title={Abbreviations}]
}

% Glossary page
\newcommand{\makeglossarypage}{%
  \printglossary[type=main, title={Glossary}]
}
