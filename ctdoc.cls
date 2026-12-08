%% ctdoc.cls -- one modular class for homework, lecture notes, papers and books
%%
%%   \documentclass[homework]{ctdoc}   problem sets (default)
%%   \documentclass[notes]{ctdoc}      lesson / lecture notes (your lesson.cls look)
%%   \documentclass[article]{ctdoc}    research papers, reports, proposals
%%   \documentclass[book]{ctdoc}       long notes in the optBook style (chapters)
%%
%% Options (key=value, any order) -- see README.md for the full table
%%   10pt | 11pt | 12pt                  default: 12pt homework/notes, 11pt article/book
%%   font      = cochineal | cm | palatino | libertinus
%%   palette   = blue | lehigh | green | mono
%%   theorems  = unnumbered | shared | separate
%%   solution  = bar | box | plain        nosolutions
%%   bib       = auto | biblatex | natbib | none
%%   bibstyle  = numeric | authoryear | alphabetic | chicago | <any biblatex style>
%%   parskip   = true | false             index  doublespace  colorlinks
%%   algorithms  showonlyrefs  hats=witch  commands=false
%%   anything else (a4paper, twocolumn, openany, draft, ...) goes to article/book
\NeedsTeXFormat{LaTeX2e}[2022-11-01]
\ProvidesClass{ctdoc}[2026/12/04 v1.0 Modular class: homework, notes, article, book]

%% ================================================================ helpers
\def\ct@ifstr#1#2{\edef\ct@tmpa{#1}\edef\ct@tmpb{#2}%
  \ifx\ct@tmpa\ct@tmpb\expandafter\@firstoftwo\else\expandafter\@secondoftwo\fi}

%% ================================================================ options
\def\ct@mode{homework}
\def\ct@size{}
\def\ct@font{cochineal}
\def\ct@palette{blue}
\def\ct@bib{auto}
\def\ct@bibstyle{numeric}
\def\ct@thm{}
\def\ct@solution{bar}
\def\ct@parskip{}
\def\ct@hats{}
\def\ct@passopts{}
\newif\ifct@solutions   \ct@solutionstrue
\newif\ifct@index
\newif\ifct@doublespace
\newif\ifct@showonlyrefs
\newif\ifct@colorlinks
\newif\ifct@algorithms
\newif\ifct@commands    \ct@commandstrue

\DeclareKeys[ctdoc]{
  mode         .store = \ct@mode,
  homework     .code  = \def\ct@mode{homework},
  notes        .code  = \def\ct@mode{notes},
  article      .code  = \def\ct@mode{article},
  book         .code  = \def\ct@mode{book},
  10pt         .code  = \def\ct@size{10pt},
  11pt         .code  = \def\ct@size{11pt},
  12pt         .code  = \def\ct@size{12pt},
  font         .store = \ct@font,
  palette      .store = \ct@palette,
  bib          .store = \ct@bib,
  bibstyle     .store = \ct@bibstyle,
  theorems     .store = \ct@thm,
  solution     .store = \ct@solution,
  solutions    .if    = ct@solutions,
  nosolutions  .code  = \ct@solutionsfalse,
  parskip      .store = \ct@parskip,
  hats         .store = \ct@hats,
  index        .if    = ct@index,
  doublespace  .if    = ct@doublespace,
  showonlyrefs .if    = ct@showonlyrefs,
  colorlinks   .if    = ct@colorlinks,
  algorithms   .if    = ct@algorithms,
  commands     .if    = ct@commands,
}
\DeclareUnknownKeyHandler[ctdoc]{\edef\ct@passopts{\ct@passopts,\CurrentOption}}
\ProcessKeyOptions[ctdoc]

\ct@ifstr{\ct@mode}{homework}{}{\ct@ifstr{\ct@mode}{notes}{}{%
\ct@ifstr{\ct@mode}{article}{}{\ct@ifstr{\ct@mode}{book}{}{%
  \ClassError{ctdoc}{Unknown mode `\ct@mode'}{Use homework, notes, article or book.}%
  \def\ct@mode{homework}}}}}

%% ---------------------------------------------------------------- mode defaults
\ct@ifstr{\ct@mode}{book}{\def\ct@base{book}}{\def\ct@base{article}}
\ifx\ct@size\@empty
  \ct@ifstr{\ct@mode}{homework}{\def\ct@size{12pt}}{%
  \ct@ifstr{\ct@mode}{notes}{\def\ct@size{12pt}}{\def\ct@size{11pt}}}
\fi
\ifx\ct@thm\@empty
  \ct@ifstr{\ct@mode}{homework}{\def\ct@thm{unnumbered}}{%
  \ct@ifstr{\ct@mode}{book}{\def\ct@thm{separate}}{\def\ct@thm{shared}}}
\fi
\ifx\ct@parskip\@empty
  \ct@ifstr{\ct@mode}{homework}{\def\ct@parskip{true}}{%
  \ct@ifstr{\ct@mode}{notes}{\def\ct@parskip{true}}{\def\ct@parskip{false}}}
\fi

%% ---------------------------------------------------------------- base class
\edef\ct@tmp{\noexpand\LoadClass[\ct@size\ct@passopts]{\ct@base}}
\ct@tmp
%% Stop ctdoc's own keys (palette=..., etc.) leaking to packages as global options.
\edef\@classoptionslist{\ct@size\ct@passopts}

%% ================================================================ core packages
\PassOptionsToPackage{dvipsnames}{xcolor}
\RequirePackage{etoolbox}
\RequirePackage{xcolor}
\RequirePackage{amsmath,amssymb,mathtools}

%% ---------------------------------------------------------------- fonts
\def\ct@fallbackfont{%
  \RequirePackage[T1]{fontenc}\RequirePackage{lmodern}}
\ct@ifstr{\ct@font}{cochineal}{%
  \IfFileExists{cochineal.sty}%
    {\RequirePackage[p,osf]{cochineal}}%
    {\ClassWarningNoLine{ctdoc}{cochineal is not installed; using Latin Modern}%
     \ct@fallbackfont}}{%
\ct@ifstr{\ct@font}{cm}{\ct@fallbackfont}{%
\ct@ifstr{\ct@font}{palatino}{\RequirePackage[T1]{fontenc}\RequirePackage[sc,osf]{mathpazo}}{%
\ct@ifstr{\ct@font}{libertinus}{%
  \IfFileExists{libertinus.sty}{\RequirePackage{libertinus}}%
    {\ClassWarningNoLine{ctdoc}{libertinus is not installed; using Latin Modern}%
     \ct@fallbackfont}}{%
  \ClassError{ctdoc}{Unknown font `\ct@font'}{Use cochineal, cm, palatino or libertinus.}%
  \ct@fallbackfont}}}}

\RequirePackage{amsthm}
\RequirePackage{bm,mathrsfs,braket}
\RequirePackage{microtype}

%% ---------------------------------------------------------------- page layout
\ct@ifstr{\ct@mode}{book}%
  {\RequirePackage[inner=1.15in,outer=1in,top=1in,bottom=1in,headheight=15pt]{geometry}}%
  {\RequirePackage[margin=1in,headheight=15pt]{geometry}}

\RequirePackage{graphicx}
\RequirePackage[labelfont=bf]{caption}
\RequirePackage{subcaption}
\RequirePackage{booktabs}
\RequirePackage{float}
\RequirePackage{enumitem}
\ct@ifstr{\ct@parskip}{true}{\RequirePackage[skip=0.6\baselineskip plus 2pt]{parskip}}{}
\RequirePackage{setspace}
\ifct@doublespace\doublespacing\fi
\RequirePackage{fancyhdr}
\RequirePackage{lastpage}
\RequirePackage{titlesec}

%% ---------------------------------------------------------------- graphics & math extras
\RequirePackage{tikz}
\usetikzlibrary{calc,arrows.meta}
\RequirePackage{pgfplots}
\pgfplotsset{compat=1.18}
\usepgfplotslibrary{fillbetween}
\RequirePackage[short]{optidef}
\RequirePackage{csquotes}
\ifct@algorithms
  \RequirePackage{algorithm}
  \RequirePackage{algpseudocode}
\fi
\ifx\ct@hats\@empty\else
  \edef\ct@tmp{\noexpand\RequirePackage[\ct@hats]{realhats}}\ct@tmp
\fi
%% showonlyrefs hides unreferenced equation numbers, but it does not see \cref,
%% so equations referenced only with \cref lose their numbers. Off by default.
\ifct@showonlyrefs\mathtoolsset{showonlyrefs}\fi

%% ---------------------------------------------------------------- ctdoc modules
\edef\ct@tmp{\noexpand\RequirePackage[palette=\ct@palette]{ct-colors}}\ct@tmp
\ifct@commands
  \IfFileExists{commands.sty}{\RequirePackage{commands}}{}
\fi
\RequirePackage{ct-tools}

\ifct@index
  \RequirePackage{imakeidx}
  \makeindex[intoc,columns=2]
\fi

%% ================================================================ bibliography
%% Write \addbibfile{references} in the preamble and \makebibliography where the
%% list goes. These work with either backend, so switching bib= never means
%% editing the document. \citet / \citep work with both (biblatex natbib=true).
\ct@ifstr{\ct@bib}{auto}{%
  \IfFileExists{biblatex.sty}{\def\ct@bib{biblatex}}{\def\ct@bib{natbib}}}{}
\ct@ifstr{\ct@bib}{biblatex}{%
  \IfFileExists{biblatex.sty}{}{%
    \ClassWarningNoLine{ctdoc}{biblatex is not installed; falling back to natbib/BibTeX}%
    \def\ct@bib{natbib}}}{}

\ct@ifstr{\ct@bib}{biblatex}{%
  \ct@ifstr{\ct@bibstyle}{chicago}{%
    \RequirePackage[authordate,backend=biber,natbib=true]{biblatex-chicago}%
  }{%
    \ct@ifstr{\ct@bibstyle}{numeric}{\def\ct@bbx{numeric-comp}}{%
    \ct@ifstr{\ct@bibstyle}{authoryear}{\def\ct@bbx{authoryear-comp}}{%
      \let\ct@bbx\ct@bibstyle}}%
    \edef\ct@tmp{\noexpand\RequirePackage[backend=biber,style=\ct@bbx,%
      natbib=true,maxbibnames=99]{biblatex}}\ct@tmp
  }%
  \newcommand\addbibfile[1]{\filename@parse{#1}%
    \ifx\filename@ext\relax\addbibresource{#1.bib}\else\addbibresource{#1}\fi}%
  \NewDocumentCommand\makebibliography{o}{%
    \IfNoValueTF{#1}{\printbibliography[heading=bibintoc]}%
                    {\printbibliography[heading=bibintoc,title={#1}]}}%
}{%
\ct@ifstr{\ct@bib}{natbib}{%
  \ct@ifstr{\ct@bibstyle}{authoryear}%
    {\RequirePackage[round]{natbib}\def\ct@bst{plainnat}}%
    {\ct@ifstr{\ct@bibstyle}{chicago}%
      {\RequirePackage[round]{natbib}\def\ct@bst{plainnat}}%
      {\RequirePackage[numbers,sort&compress]{natbib}\def\ct@bst{plainnat}}}%
  \def\ct@bibfiles{}%
  \newcommand\addbibfile[1]{\filename@parse{#1}%
    \xdef\ct@bibfiles{\ifx\ct@bibfiles\@empty\else\ct@bibfiles,\fi
      \filename@area\filename@base}}%
  \@ifundefined{chapter}%
    {\renewcommand\bibsection{\section*{\refname}\addcontentsline{toc}{section}{\refname}}}%
    {\renewcommand\bibsection{\chapter*{\bibname}\addcontentsline{toc}{chapter}{\bibname}}}%
  \NewDocumentCommand\makebibliography{o}{\begingroup
    \IfValueT{#1}{\def\refname{#1}\def\bibname{#1}}%
    \bibliographystyle{\ct@bst}\bibliography{\ct@bibfiles}\endgroup}%
}{%
  \newcommand\addbibfile[1]{}%
  \newcommand\makebibliography[1][]{%
    \ClassWarning{ctdoc}{\string\makebibliography\space used with bib=none}}%
}}

%% ================================================================ links & refs
\ifct@colorlinks
  \PassOptionsToPackage{colorlinks,linkcolor=ctdark,citecolor=ctaccent,urlcolor=ctaccent}{hyperref}
\else
  \PassOptionsToPackage{hidelinks}{hyperref}
\fi
\RequirePackage[pdfusetitle,bookmarksnumbered]{hyperref}
\RequirePackage[capitalise,noabbrev,nameinlink]{cleveref}

%% ================================================================ theorems & problems
\ct@ifstr{\ct@mode}{book}{\def\ct@within{chapter}}{\def\ct@within{section}}
\edef\ct@tmp{\noexpand\RequirePackage[numbering=\ct@thm,within=\ct@within]{ct-theorems}}\ct@tmp
\edef\ct@tmp{\noexpand\PassOptionsToPackage{solution=\ct@solution}{ct-problems}}\ct@tmp
\ifct@solutions\else\PassOptionsToPackage{nosolutions}{ct-problems}\fi
\RequirePackage{ct-problems}

%% ================================================================ metadata
\def\ct@subtitle{}     \newcommand\subtitle[1]{\gdef\ct@subtitle{#1}}
\def\ct@course{}       \newcommand\course[1]{\gdef\ct@course{#1}}
\def\ct@institution{}  \newcommand\institution[1]{\gdef\ct@institution{#1}}
\def\ct@docnumber{}    \newcommand\docnumber[1]{\gdef\ct@docnumber{#1}}
\def\ct@keywords{}     \newcommand\keywords[1]{\gdef\ct@keywords{#1}}
\let\org\course        % your old name for the course field
\def\ct@shorttitle{}
\def\ct@shortauthor{}
%% \title[short title for headers]{Full Title}, \author[short]{Full}
\RenewDocumentCommand\title{om}{\gdef\@title{#2}%
  \IfNoValueTF{#1}{\gdef\ct@shorttitle{#2}}{\gdef\ct@shorttitle{#1}}}
\RenewDocumentCommand\author{om}{\gdef\@author{#2}%
  \IfNoValueTF{#1}{\gdef\ct@shortauthor{#2}}{\gdef\ct@shortauthor{#1}}}

\newcommand\ct@headtitle{{\let\\\space\let\thanks\@gobble\ct@shorttitle}}
\newcommand\ct@headauthor{{\def\and{, }\def\\{, }\let\thanks\@gobble\ct@shortauthor}}
\newcommand\ct@authorline{{\def\and{, }\def\\{, }\@author}%
  \ifx\@date\@empty\else\ \textperiodcentered\ \@date\fi}
\newcommand\ct@pageofpages{Page \thepage\ of \pageref*{LastPage}}

%% ================================================================ title blocks
%% Each mode replaces \@maketitle (or \maketitle for book); \thanks still works.
\newcommand\ct@bigfont{\fontsize{30}{36}\selectfont\bfseries}

\newcommand\ct@titleblock@homework{%
  \begin{flushright}
    \vspace*{-3em}%
    {\ct@bigfont\color{ctaccent}\rule[0.25em]{3in}{1pt}\ \@title\par}%
    \ifx\ct@subtitle\@empty
      \ifx\ct@course\@empty\else{\LARGE\itshape\color{ctdark}\ct@course\par}\fi
    \else
      {\LARGE\itshape\color{ctdark}\ct@subtitle\par}%
    \fi
    \vspace{0.4em}%
    {\normalsize\ct@authorline\par}%
  \end{flushright}%
  \vspace{0.5em}}

\newcommand\ct@titleblock@notes{%
  \noindent
  \ifx\ct@docnumber\@empty
    \begin{minipage}[b]{\linewidth}\raggedright\ct@bigfont\color{ctaccent}\@title\end{minipage}%
  \else
    \begin{minipage}[b]{0.72\linewidth}\raggedright\ct@bigfont\color{ctaccent}\@title\end{minipage}%
    \hfill
    \begin{minipage}[b]{0.25\linewidth}\raggedleft\ct@bigfont\color{ctaccent}\ct@docnumber\end{minipage}%
  \fi\par
  \vspace{4pt}%
  \noindent\begin{tikzpicture}
    \draw[{Circle[open,length=6pt]}-{Circle[open,length=6pt]}, ultra thick, ctaccent]
      (0,0) -- (\linewidth-1.6pt,0);
  \end{tikzpicture}\par
  \vspace{2pt}%
  \noindent{\itshape\color{ctdark}%
    \ifx\ct@subtitle\@empty\ct@course\else\ct@subtitle\fi}%
  \hfill{\small\ct@authorline}\par
  \vspace{1em}}

\newcommand\ct@titleblock@article{%
  \null\vskip 2em%
  \begin{center}
    {\LARGE\bfseries\color{ctdark}\@title\par}%
    \ifx\ct@subtitle\@empty\else\vskip .4em{\large\itshape\ct@subtitle\par}\fi
    \vskip 1.2em
    {\large\lineskip .5em\begin{tabular}[t]{c}\@author\end{tabular}\par}%
    \ifx\ct@institution\@empty\else\vskip .5em{\large\ct@institution\par}\fi
    \ifx\ct@course\@empty\else\vskip .5em{\large\ct@course\par}\fi
    \ifx\@date\@empty\else\vskip .8em{\@date\par}\fi
  \end{center}%
  \par\vskip 1em}

%% ================================================================ mode layouts
\renewcommand\headrulewidth{0.4pt}

%% ---------------------------------------------------------------- homework & notes
\def\ct@hwnotes{%
  \fancypagestyle{plain}{\fancyhf{}\fancyfoot[C]{\ct@pageofpages}%
    \renewcommand\headrulewidth{0pt}}%
  \fancypagestyle{ct@main}{\fancyhf{}%
    \fancyhead[L]{\textbf{\ifx\ct@course\@empty\else\ct@course: \fi\ct@headtitle}}%
    \fancyhead[R]{\ct@headauthor}%
    \fancyfoot[C]{\ct@pageofpages}}%
  \pagestyle{ct@main}}

\ct@ifstr{\ct@mode}{homework}{%
  \ct@hwnotes
  \let\@maketitle\ct@titleblock@homework
  \setcounter{secnumdepth}{0}%
  \titleformat{\section}{\large\bfseries\color{ctdark}}{\thesection}{.75em}{}%
  \titleformat{\subsection}{\normalsize\bfseries\color{ctdark}}{\thesubsection}{.75em}{}%
}{}

\ct@ifstr{\ct@mode}{notes}{%
  \ct@hwnotes
  \let\@maketitle\ct@titleblock@notes
  \titleformat{\section}{\Large\bfseries\color{ctaccent}}{$\bullet$\ \thesection}{.6em}{}%
  \titleformat{name=\section,numberless}{\Large\bfseries\color{ctaccent}}{}{0pt}{$\bullet$\ }%
  \titleformat{\subsection}{\large\bfseries\color{ctaccent}}{$\circ$\ \thesubsection}{.6em}{}%
  \titleformat{name=\subsection,numberless}{\large\bfseries\color{ctaccent}}{}{0pt}{$\circ$\ }%
}{}

%% ---------------------------------------------------------------- article
\ct@ifstr{\ct@mode}{article}{%
  \fancypagestyle{plain}{\fancyhf{}\fancyfoot[C]{\thepage}\renewcommand\headrulewidth{0pt}}%
  \fancypagestyle{ct@main}{\fancyhf{}%
    \fancyhead[L]{\small\itshape\ct@headtitle}%
    \fancyhead[R]{\small\ct@headauthor}%
    \fancyfoot[C]{\thepage}}%
  \pagestyle{ct@main}%
  \let\@maketitle\ct@titleblock@article
  \titleformat{\section}{\large\bfseries}{\color{ctaccent}\thesection}{.8em}{}%
  \titleformat{\subsection}{\normalsize\bfseries}{\color{ctaccent}\thesubsection}{.8em}{}%
  \titleformat{\subsubsection}{\normalsize\bfseries\itshape}{\thesubsubsection}{.8em}{}%
  \AtEndEnvironment{abstract}{%
    \ifx\ct@keywords\@empty\else\par\medskip\noindent\textbf{Keywords:}\ \ct@keywords\fi}%
}{}

%% ---------------------------------------------------------------- book (optBook style)
\ct@ifstr{\ct@mode}{book}{%
  % running heads:  even "12  Chapter 1. Title"   odd "1.1. Section  13"
  \renewcommand\chaptermark[1]{\markboth{%
    \ifnum\c@secnumdepth>\m@ne\if@mainmatter\chaptername\ \thechapter.\ \fi\fi#1}{}}%
  \renewcommand\sectionmark[1]{\markright{\ifnum\c@secnumdepth>\z@\thesection.\ \fi#1}}%
  \fancypagestyle{plain}{\fancyhf{}\fancyfoot[C]{\thepage}\renewcommand\headrulewidth{0pt}}%
  \fancypagestyle{ct@main}{\fancyhf{}%
    \fancyhead[LE]{\thepage\hspace{1.2em}{\small\scshape\leftmark}}%
    \fancyhead[RO]{{\small\scshape\rightmark}\hspace{1.2em}\thepage}}%
  \pagestyle{ct@main}%
  % blank pages before right-hand chapters stay empty
  \renewcommand\cleardoublepage{\clearpage\if@twoside\ifodd\c@page\else
    \hbox{}\thispagestyle{empty}\newpage\fi\fi}%
  % chapter: "Chapter 1" / big title / accent rule
  \titleformat{\chapter}[display]{\normalfont\bfseries}%
    {\Large\color{ctaccent}\chaptertitlename\ \thechapter}{10pt}%
    {\Huge\color{ctdark}}[\vspace{4pt}{\color{ctaccent}\titlerule[1pt]}]%
  \titleformat{name=\chapter,numberless}[display]{\normalfont\bfseries}{}{0pt}%
    {\Huge\color{ctdark}}[\vspace{4pt}{\color{ctaccent}\titlerule[1pt]}]%
  \titlespacing*{\chapter}{0pt}{20pt}{24pt}%
  \titleformat{\section}{\Large\bfseries}{\color{ctaccent}\thesection}{.8em}{}%
  \titleformat{\subsection}{\large\bfseries}{\color{ctaccent}\thesubsection}{.8em}{}%
  % title page
  \renewcommand\maketitle{\begin{titlepage}\centering
    \null\vfill
    {\Huge\bfseries\color{ctdark}\@title\par}%
    \ifx\ct@subtitle\@empty\else\vskip 1em{\Large\itshape\ct@subtitle\par}\fi
    \vskip 1.5em{\color{ctaccent}\rule{0.5\linewidth}{1pt}}\vskip 1.5em
    {\Large\def\and{\par}\@author\par}%
    \ifx\ct@institution\@empty\else\vskip .75em{\large\ct@institution\par}\fi
    \ifx\ct@course\@empty\else\vskip .5em{\large\ct@course\par}\fi
    \vskip .5em{\large\@date\par}%
    \vfill\null
  \end{titlepage}}%
  % front-matter helpers
  \newenvironment{dedication}{\cleardoublepage\thispagestyle{empty}%
    \vspace*{0.3\textheight}\begin{center}\itshape}{\end{center}\cleardoublepage}%
  \newcommand\unnumberedchapter[1]{\chapter*{#1}%
    \addcontentsline{toc}{chapter}{#1}\markboth{#1}{#1}}%
}{}

\endinput