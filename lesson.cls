%%% Header
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{lesson}[Lesson template.]

%%% Boring
\LoadClass[12pt]{article}

%%% Layout and Formatting
\RequirePackage[margin=1in, headheight=15pt]{geometry}
\RequirePackage{xcolor}
\RequirePackage{xparse}
\RequirePackage{environ}
\RequirePackage{contour}
\RequirePackage{ulem}
\RequirePackage{microtype}
\RequirePackage{bm}
\RequirePackage{mathrsfs}
\RequirePackage{caption}


%\setlength{\parskip}{\baselineskip}

%%% Extra
\RequirePackage[p, osf]{cochineal}
\RequirePackage{enumitem}
\RequirePackage{fancyhdr}
\RequirePackage[hidelinks]{hyperref}
\RequirePackage[explicit]{titlesec}
\RequirePackage{lastpage}
\RequirePackage{graphics}
\RequirePackage{svg}

\RequirePackage[labelfont=bf]{caption}
\RequirePackage{booktabs}

\RequirePackage{float}

\RequirePackage{mdframed}
\newmdenv[topline=false, rightline=false, bottomline=false, leftmargin=1em]{block}
\usepackage[dvipsnames]{xcolor}

% \RequirePackage{stix}

\RequirePackage[short]{optidef}

\RequirePackage{pgfplots}
\usepgfplotslibrary{fillbetween}

\RequirePackage[witch]{realhats}

\newcommand{\hr}{
    \begin{center}
        \rule{0.5\textwidth}{0.4pt}
    \end{center}
}

\newcommand{\sep}{\vspace{1em}}

%%% Mathematical
\RequirePackage{amsmath, amssymb, amsthm, amsfonts}
\RequirePackage{mathtools}

\RequirePackage{tikz}
\usetikzlibrary{calc}
\usetikzlibrary{arrows}
\RequirePackage{pgfplots}

\pgfplotsset{compat=1.18}
\mathtoolsset{showonlyrefs}

%%% Custom
\RequirePackage{commands}

% code formating
\RequirePackage{listings}
\RequirePackage{xcolor}
\lstset{
  language=C,
  basicstyle=\ttfamily\small,
  keywordstyle=\bfseries\color{blue},   % bold blue for keywords
  identifierstyle=\bfseries,            % bold identifiers (like function names)
  commentstyle=\color{gray},
  stringstyle=\color{red},
  numbers=left,
  numberstyle=\tiny\color{gray},
  stepnumber=1,
  numbersep=5pt,
  tabsize=2,
  showspaces=false,
  showstringspaces=false,
  breaklines=true,
  captionpos=b
}

%allows for double spacing
\RequirePackage{setspace}

% bib stuff
%\usepackage[authordate,backend=biber]{biblatex-chicago}
%\addbibresource{ARTS242/bib.bib}


%%%% Theorems, etc

%%theorem formatting
\RequirePackage{etoolbox}

\makeatletter

\patchcmd\deferred@thm@head
  {\addvspace{-\parskip}}
  {}
  {}{\typeout{\string\deferred@thm@head patch failed!}}

\makeatletter 

\theoremstyle{definition}
\newtheorem*{definition}{Definition}

\theoremstyle{plain}
\newtheorem*{theorem}{Theorem}
\newtheorem{numthm}{Theorem}

\theoremstyle{definition}
\newtheorem*{example}{Example}

\theoremstyle{definition}
\newtheorem*{lemma}{Lemma}

\theoremstyle{plain}
\newtheorem*{prop}{Proposition}

\theoremstyle{definition}
\newtheorem*{corollary}{Corollary}

\theoremstyle{remark}
\newtheorem*{remark}{Remark}

\theoremstyle{definition}
\newtheorem{fp}{\#}

\theoremstyle{definition}
\newtheorem{examproblem}{Problem}

\newcommand*{\org}[1]{\newcommand{\@org}{#1}}

\fancypagestyle{firststyle}{
    \fancyhf{}
    \cfoot{Page \thepage\ of \pageref{LastPage}}
    \renewcommand{\headrulewidth}{0cm}
}

\fancypagestyle{nonfirststyle}{
    \fancyhf{}
    \lhead{\textbf{\@org: \@title{}}}
    \rhead{\@author{}}
    \cfoot{Page \thepage\ of \pageref{LastPage}}
}
\pagestyle{nonfirststyle}

\setlength{\parindent}{0pt}

\titleformat{\section}{\Large\bfseries}{}{0em}{\textcolor{a}{$\bullet$ #1 $\bullet$}}

\titleformat{\subsection}{\large\bfseries}{}{0em}{\textcolor{a}{$\circ$ #1 $\circ$}}

\setlength{\ULdepth}{1.8pt}
\contourlength{0.8pt}

\newcommand\bolden[1]{{\boldmath\bfseries#1}}

\newcommand{\ul}[1]{
  \uline{\phantom{#1}}%
  \llap{\contour{white}{#1}}%
}

%%% Colors
% \definecolor{a}{HTML}{3f6e36}
% \definecolor{b}{HTML}{293e25}
\definecolor{a}{HTML}{2a52be}
\definecolor{b}{HTML}{201D52}



%\def \assignment#1#2{\thispagestyle{empty} \begin{flushright}{\vspace*{-3em} \raggedleft\fontsize{30}{36}\selectfont\bfseries \textcolor{a}{\rule[0.25em]{3in}{1pt} #1}} \end{flushright} \begin{flushright} \LARGE{\textit{\textcolor{b}{#2}}} \end{flushright}}

\def \lesson#1#2{
\thispagestyle{empty}
\begin{minipage}[b]{0.65\linewidth}
    \begin{flushleft}
       \raggedright\fontsize{30}{36}\selectfont\bfseries \textcolor{a}{#1} 
    \end{flushleft} 
\end{minipage}
\hfill
\begin{minipage}[b]{0.30\linewidth}
    \begin{flushright} 
        \raggedleft\fontsize{30}{36}\selectfont\bfseries \textcolor{a}{#2} 
    \end{flushright}
\end{minipage}
\vspace{-8pt}
\myrule{o}{o}{\linewidth}
}

%%% Fancy
\newcommand{\highlightedtext}[3]{\colorbox{#1}{\texttt{\color{#2} #3}}}

\newcommand{\taggedcomment}[3]{
    \highlightedtext{#1}{white}{#2}
    \highlightedtext{white}{#1}{#3}
}

\newcommand{\todo}[1]{\taggedcomment{orange}{TODO}{#1}}
\newcommand{\note}[1]{\taggedcomment{blue}{NOTE}{#1}}

%% making lines
\newcommand{\myrule}[4][]{
    \begin{center}
        \begin{tikzpicture}
            \draw[#2-#3, ultra thick, color=a, #1] (0,0) to (#4,0);
        \end{tikzpicture}
    \end{center}
}


%%%% Homework Problem
\newcommand{\prob}[3]{\bolden{$(#1)$}\enspace #2 \begin{block} #3 \end{block}}
\newcommand{\problem}[2]{\begin{fp} #1 \end{fp} \begin{block} #2 \end{block}}
\newcommand{\textprob}[4]{\bolden{$(#1)$}\bolden{\color{Periwinkle}$(#2)$}\enspace #3 \begin{block} #4 \end{block}}
\newcommand{\lem}[2]{\textbf{Lemma:}\enspace #1 \begin{block} #2 \end{block}}

%%%% Exam Problem
\newcommand{\testproblem}[2]{\begin{examproblem} #1 \end{examproblem} \begin{block} #2 \end{block}}

\newcommand{\notes}[2]{\bolden{Note $#1$:}\enspace #2}

%%%% Lesson planning
%\newcommand{}[]{}