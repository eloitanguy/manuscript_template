% based on Dissertate by suchow@post.harvard.edu
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{Dissertate}[Dissertate Class]
\LoadClass[11pt, oneside, a4paper,openright]{book}

\usepackage[french,english]{babel}
\usepackage{lmodern}
\renewcommand{\rmdefault}{lmroman}


% Text layout.
\RequirePackage[
  left=2.5cm,
  right=2.5cm,
  top=1.5cm,
  bottom=2cm,
  a4paper
]{geometry}
\voffset=0.5cm
%\usepackage{ragged2e}
%\RaggedRight
\RequirePackage{graphicx}
\parindent 12pt
\RequirePackage{lettrine}
\RequirePackage{setspace}
\RequirePackage{verbatim}

% Fonts.
\RequirePackage{color}
\usepackage{hyperref}
\RequirePackage{url}
\RequirePackage[dvipsnames]{xcolor}
\RequirePackage{amssymb}

% \renewcommand{\thefootnote}{\fnsymbol{footnote}}

% Set upper-case letters for \part numbers
\renewcommand{\thepart}{\Alph{part}}

% Redefine chapter numbering to include part number
% If no current part, chapter number is 0
% If chapter 0 in part P, chapter number is P.0
\makeatletter
\renewcommand{\thechapter}{%
  \ifnum\value{part}=0
    0%
  \else
    \thepart.%
    \ifnum\value{chapter}=0
      0%
    \else
      \Roman{chapter}%
    \fi
  \fi
}
\makeatother

% Make chapters start at 1 at each part
\usepackage{etoolbox}
\pretocmd{\part}{\setcounter{chapter}{0}}{}{}

% Headings and headers.
\RequirePackage{fancyhdr}
\RequirePackage[tiny, md, sc]{titlesec}
\setlength{\headheight}{15pt}
\pagestyle{plain}
\RequirePackage{titling}

\newcommand{\dfil}[1]{#1~~{\tiny \dotfill}}

\makeatletter
  \def\vhrulefill#1{\leavevmode\leaders\hrule\@height#1\hfill \kern\z@}
\makeatother

\setcounter{secnumdepth}{3}
%\renewcommand{\thesubsubsection}{\thesubsection.\alph{subsubsection}}

\titleformat{\section}
  {\ROBCB\Large\color{\BoxColor}}
  {\thesection}{1em}{\dfil}
  
\titleformat{\subsection}
  {\ROBC\large\color{\BoxColor}}
  {\dotfill \thesubsection}{1em}{}
  
\titleformat{\subsubsection}
  {\ROBCL\large\color{\BoxColor}}
  {\dotfill \thesubsubsection}{1em}{}

% Main ToC (depth set in main tex file)
\usepackage{etoc}
\usepackage[titles]{tocloft}
\usepackage[titletoc]{appendix}
\renewcommand{\cftsecleader}{\cftdotfill{\cftdotsep}}
\renewcommand{\cftpartfont}{\Large \ROBC}
\renewcommand{\cftchapfont}{\normalsize \ROBC}
\renewcommand{\cftchappagefont}{\ROBC} 
\renewcommand{\cftsecfont}{\ROBCL}
\renewcommand{\cftsecpagefont}{\ROBCL} 
\renewcommand\listfigurename{Listing of figures}
\renewcommand\listtablename{Listing of tables}
\renewcommand{\cftchapdotsep}{\cftdotsep}
\renewcommand{\cfttoctitlefont}{\Huge\ROBCB} 

% toc number spacing
%\setlength{\cftpartnumwidth}{4em}
\setlength{\cftchapnumwidth}{2em}
\setlength{\cftsecnumwidth}{3em}
\setlength{\cftsubsecnumwidth}{3.5em}

% Endmatter
\renewcommand{\setthesection}{\arabic{chapter}.A\arabic{section}}

\RequirePackage[palatino]{quotchap}
\renewcommand*{\chapterheadstartvskip}{\vspace*{-0.5\baselineskip}}
\renewcommand*{\chapterheadendvskip}{\vspace{1.3\baselineskip}}

\definecolor{chaptergrey}{HTML}{008761}

\hypersetup{colorlinks=true, %set true if you want colored links
    linktoc=all,     %set to all if you want both sections and subsections
    % linked
    linkcolor=blue,  %choose some color if you want links to stand out
} \PassOptionsToPackage{unicode}{hyperref}
\PassOptionsToPackage{naturalnames}{hyperref}

\newcommand{\abstractpage}{
    \newpage
%    \setcounter{page}{1}
%    \pagenumbering{arabic}
     \thispagestyle{empty}
%    \lhead{Co-advisors: \\\@coadvisorOne \\
%    \@coadvisorTwo}
%    \rhead{\@author\\[\baselineskip]}
    \renewcommand{\headrulewidth}{0.0pt}
%    \vspace*{35pt}
%    \begin{center}
%    \Large {\ROBC\textcolor{SchoolColor}{\@title}} \normalsize \\
%    \vspace*{20pt}
	\chapter*{Abstract}
%	\vspace{-1cm}
%	\vhrulefill{1pt}
    \input{frontmatter/abstract_en}
    
	%\vspace*{20pt}
	
	\chapter*{Résumé}
    \input{frontmatter/abstract_fr} 
    
%    \vspace*{\fill}
%    \newpage \lhead{} \rhead{}
%    \cfoot{\thepage}
}

\newcommand{\acknowledgments}{
    \chapter*{Acknowledgments}
    \noindent
    \input{frontmatter/thanks/thanks.tex}
    \vspace*{\fill} \newpage
}

\newcommand{\lab}{
	\thispagestyle{empty}
    \vspace*{\fill}
    \noindent \input{frontmatter/lab}
	\newpage
}

\newcommand{\dedicationpage}{
	\renewcommand{\headrulewidth}{0.0pt}
%    \setcounter{page}{1}
%    \pagenumbering{roman}
    \newpage \thispagestyle{fancy} \vspace*{\fill}
    \scshape \noindent \input{frontmatter/dedication}
    \vspace*{\fill} \newpage \rm
}

\titlespacing*{\chapter}{0pt}{-20pt}{40pt}
\titleformat{\chapter}[display]{\ROBCB\fontsize{100pt}{100pt}\selectfont\color{\BoxColor}}{\thechapter}{2pt}{\huge\ROBCB\color{\BoxColor}}

\makeatletter  % . at the end of paragraph
\renewcommand\paragraph[1]{%
  \@startsection{paragraph}{4}{\z@}%
    {3.25ex \@plus1ex \@minus.2ex}%
    {-1em}%
    {\normalfont\normalsize\bfseries}%
  {#1.}%
}
\makeatother

\let\Chaptermark\chaptermark
\def\chaptermark#1{\def\Chaptername{#1}\Chaptermark{#1}}

% to avoid side bars on part pages
\newif\ifpartpage
\partpagefalse
% Customize the \part heading
\newcommand{\partwithsummary}[3]{%
    \stepcounter{part}
    \cleardoublepage
    \thispagestyle{plain}
    \phantomsection
    \begingroup
    \centering
    {\color{#2}\ROBCB\fontsize{130pt}{100pt}\selectfont \partname~\thepart\par}
    \vspace{2em}
    {\color{#2}\ROBCB\fontsize{40pt}{40pt}\selectfont #1\par}
    \vspace{4em}
    \begin{tcolorbox}[colback=#2!5!white, colframe=#2, width=\textwidth, 
        boxrule=1pt]
        #3
    \end{tcolorbox}
    \endgroup
    \setcounter{chapter}{0}
    \addcontentsline{toc}{part}{\protect\numberline{\Alph{part}}\texorpdfstring{\qquad}{} #1}
    \label{part:\thepart}
    \markboth{}{}
}

% fix chapter links
\renewcommand\theHchapter{\thepart.\thechapter}

% abstract env
\newenvironment{abstract}
  {\begin{center}
     \bfseries Abstract\vspace{0.5em}\par
     \normalfont
     \begin{quote}}
  {\end{quote}
   \end{center}}
