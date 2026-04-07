% =====================================================================
%  dlh.cls -- Document class for The Journal for Digital Legal History
%  Compiles under pdfLaTeX, XeLaTeX, or LuaLaTeX
% =====================================================================
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{dlh}[2026/04/07 v1.0 DLH journal class]

% ---- Inherit from article ------------------------------------------
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax
\LoadClass[11pt,a4paper]{article}

% ---- Page geometry -------------------------------------------------
\RequirePackage[a4paper,top=2.5cm,bottom=2.5cm,left=2.5cm,right=2.5cm,
                headheight=32pt,headsep=14pt,footskip=1.2cm]{geometry}

% ---- Fonts: Carlito (Calibri-metric), engine-agnostic --------------
\RequirePackage[T1]{fontenc}
\RequirePackage[sfdefault]{carlito}

% ---- Language & quotation marks ------------------------------------
\RequirePackage[british]{babel}
\RequirePackage[british=british]{csquotes}
\MakeOuterQuote{'}    % single quotes; \enquote{} for nesting

% ---- Single spacing, justified body --------------------------------
\RequirePackage{setspace}
\singlespacing

% ---- Paragraph indentation: standard LaTeX behaviour ---------------
% First paragraph after a heading flush left; subsequent paragraphs
% indented. This matches the published Romein article.
\setlength{\parindent}{1.25em}

% ---- Numbered headings: "1.", "1.1.", "1.1.1." ---------------------
% A full line of whitespace above each section heading.
\RequirePackage{titlesec}
\titleformat{\section}
  {\normalfont\bfseries\large}{\thesection.}{0.6em}{}
\titleformat{\subsection}
  {\normalfont\bfseries\normalsize}{\thesubsection.}{0.6em}{}
\titleformat{\subsubsection}
  {\normalfont\itshape\normalsize}{\thesubsubsection.}{0.6em}{}
\titlespacing*{\section}{0pt}{\baselineskip}{0.9ex plus .2ex}
\titlespacing*{\subsection}{0pt}{0.7\baselineskip}{0.7ex plus .2ex}

% ---- Footnotes (9 pt, hanging) -------------------------------------
\RequirePackage[hang,flushmargin]{footmisc}
\renewcommand{\footnotesize}{\fontsize{9pt}{11pt}\selectfont}

\RequirePackage{microtype}

% ---- Captions ------------------------------------------------------
% Per house style: 9 pt, italic, justified, label "Table N" / "Figure N"
% with no full stop, no bold.
\RequirePackage{caption}
\DeclareCaptionFormat{dlh}{\fontsize{9pt}{11pt}\selectfont\itshape #1#2#3}
\captionsetup{format=dlh,labelsep=space,justification=justified,
              singlelinecheck=false}

% ---- Block quotations: indented, no quote marks (>25 words) --------
\RequirePackage{quoting}
\quotingsetup{vskip=0.5\baselineskip,leftmargin=2em,rightmargin=2em,
              font=small}

% ---- Graphics, tables, links ---------------------------------------
\RequirePackage{graphicx}
\RequirePackage{booktabs}
\RequirePackage{array}
\RequirePackage{tabularx}
\RequirePackage[hidelinks,breaklinks=true]{hyperref}
\RequirePackage{doi}

% ---- Bibliography: Chicago footnotes, 10 pt, hanging-indent list ---
\RequirePackage[notes,short,backend=biber,giveninits=false]{biblatex-chicago}
\renewcommand*{\bibfont}{\fontsize{10pt}{12pt}\selectfont}

% ---- ORCID helper --------------------------------------------------
% Usage: {Jane Q.\ Historian \dlhorcid{0000-0001-2345-6789}}
\newcommand{\dlhorcid}[1]{%
  \,\href{https://orcid.org/#1}{\small[ORCID:~#1]}}

% ---- Page styles ---------------------------------------------------
\RequirePackage{fancyhdr}
% Inside pages: small logo top-right, ISSN bottom-left, page number
% bottom-centre. Footer text in 8 pt per house style.
\newcommand{\dlhfootfont}{\fontsize{8pt}{10pt}\selectfont}
\pagestyle{fancy}
\fancyhf{}
\fancyhead[R]{\includegraphics[width=4.5cm]{dlh-logo.jpg}}
\fancyfoot[L]{\dlhfootfont ISSN: 2796-0226}
\fancyfoot[C]{\dlhfootfont \thepage}
\renewcommand{\headrulewidth}{0pt}
% Cover page: no header, same footer
\fancypagestyle{dlhcover}{%
  \fancyhf{}
  \fancyfoot[L]{\dlhfootfont ISSN: 2796-0226}
  \fancyfoot[C]{\dlhfootfont \thepage}
  \renewcommand{\headrulewidth}{0pt}}

% ---- Cover-page + title-block command ------------------------------
% \dlhmeta{Title}{Author(s)}{Affiliation}{Issue}{Year}{DOI}{Keywords}{Abstract}
\newcommand{\dlhmeta}[8]{%
  \thispagestyle{dlhcover}
  \begin{center}
    \includegraphics[width=\textwidth]{dlh-logo.jpg}
  \end{center}
  \vspace{0.5em}
  \noindent{\small Publishing licence: %
    \href{https://creativecommons.org/licenses/by/4.0/}%
         {https://creativecommons.org/licenses/by/4.0/} CC-BY 4.0\par}
  \vspace{1em}

  \renewcommand{\arraystretch}{1.4}%
  \noindent\begin{tabularx}{\textwidth}{|>{\bfseries}p{0.22\textwidth}|X|}
    \hline
    Title:    & #1 \\ \hline
    Author:   & #2 \\ \hline
    Issue:    & #4 \\ \hline
    Year:     & #5 \\ \hline
    DOI:      & \href{https://doi.org/#6}{#6} \\ \hline
    Keywords: & #7 \\ \hline
    Abstract: & #8 \\ \hline
  \end{tabularx}
  \newpage

  \begin{center}
    {\fontsize{16pt}{20pt}\selectfont\bfseries #1\par}
    \vspace{1.5em}
    {\fontsize{12pt}{14pt}\selectfont #2\par}
    \vspace{0.3em}
    {\fontsize{12pt}{14pt}\selectfont #3\par}
  \end{center}
  \vspace{1.5em}}

% ---- CRediT contributor-roles table --------------------------------
% \creditroles renders the full 14-role CRediT taxonomy as a table,
% with a blank "Contributor(s)" column for authors to fill in.
% See https://credit.niso.org/ for the canonical definitions.
\newcommand{\creditroles}{%
  \renewcommand{\arraystretch}{1.3}%
  \noindent\begin{tabularx}{\textwidth}{|p{0.30\textwidth}|X|}
    \hline
    \textbf{CRediT role} & \textbf{Contributor(s)} \\ \hline
    Conceptualisation              & \\ \hline
    Data curation                  & \\ \hline
    Formal analysis                & \\ \hline
    Funding acquisition            & \\ \hline
    Investigation                  & \\ \hline
    Methodology                    & \\ \hline
    Project administration         & \\ \hline
    Resources                      & \\ \hline
    Software                       & \\ \hline
    Supervision                    & \\ \hline
    Validation                     & \\ \hline
    Visualisation                  & \\ \hline
    Writing -- original draft      & \\ \hline
    Writing -- review \& editing   & \\ \hline
  \end{tabularx}}

\endinput
