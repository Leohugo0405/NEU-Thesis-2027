\NeedsTeXFormat{LaTeX2e}[2021/06/01]
\ProvidesClass{neu-thesis}[2026/12/19 NEU undergraduate thesis, community template]
% 学校附件 9（2025.10 版）及附件 10（2027 届电子封皮）
\RequirePackage{iftex}
\RequireXeTeX
\newif\ifNEUportable
\DeclareOption{portable}{\NEUportabletrue}
\ProcessOptions\relax
\LoadClass[a4paper,UTF8,twoside,openright,zihao=-4,fontset=none,linespread=1]{ctexbook}
\RequirePackage[asymmetric,left=30mm,right=25mm,top=25mm,bottom=25mm,
  headheight=5.5mm,headsep=4.5mm,footskip=10mm,bindingoffset=0mm]{geometry}
\RequirePackage{amsmath,unicode-math}
\RequirePackage{graphicx,tikz,booktabs,array,tabularx,longtable}
\RequirePackage{caption,subcaption,fancyhdr,enumitem,etoolbox,perpage,pifont}
\RequirePackage{pdfpages}
\RequirePackage[sort&compress]{gbt7714}
\RequirePackage{xurl}
\RequirePackage[unicode,hidelinks,bookmarksnumbered=true,bookmarksopen=true,
  bookmarksopenlevel=0,pdfdisplaydoctitle=true,linktoc=all]{hyperref}
\RequirePackage{bookmark}

% 文件优先，系统字体其次，缺少时只为相应字体启用 TeX Live 备选项。
\newcommand{\NEU@termes}{%
  \setmainfont{texgyretermes-regular.otf}[BoldFont=texgyretermes-bold.otf,
    ItalicFont=texgyretermes-italic.otf,BoldItalicFont=texgyretermes-bolditalic.otf]%
  \typeout{NEU-FONT latin = TeX Gyre Termes}}
\newcommand{\NEU@song}{%
  \setCJKmainfont{FandolSong-Regular.otf}[BoldFont=FandolSong-Bold.otf,
    ItalicFont=FandolKai-Regular.otf,Script=Default]%
  \typeout{NEU-FONT song = FandolSong}}
\newcommand{\NEU@hei}{%
  \setCJKsansfont{FandolHei-Regular.otf}[BoldFont=FandolHei-Bold.otf,Script=Default]%
  \typeout{NEU-FONT hei = FandolHei}}
\ifNEUportable
  \NEU@termes\NEU@song\NEU@hei
\else
  \IfFileExists{fonts/times.ttf}{%
    \setmainfont{times.ttf}[Path=fonts/,BoldFont=timesbd.ttf,ItalicFont=timesi.ttf,
      BoldItalicFont=timesbi.ttf]\typeout{NEU-FONT latin = Times New Roman (file)}%
  }{\IfFontExistsTF{Times New Roman}{%
    \setmainfont{Times New Roman}\typeout{NEU-FONT latin = Times New Roman (system)}%
  }{\NEU@termes}}
  \IfFileExists{fonts/simsun.ttc}{%
    \setCJKmainfont{simsun.ttc}[Path=fonts/,FontIndex=0,AutoFakeBold=2.4,AutoFakeSlant=.18]
    \typeout{NEU-FONT song = SimSun (file)}%
  }{\IfFontExistsTF{SimSun}{%
    \setCJKmainfont{SimSun}[AutoFakeBold=2.4,AutoFakeSlant=.18]\typeout{NEU-FONT song = SimSun (system)}%
  }{\NEU@song}}
  \IfFileExists{fonts/simhei.ttf}{%
    \setCJKsansfont{simhei.ttf}[Path=fonts/,AutoFakeBold=1.8]\typeout{NEU-FONT hei = SimHei (file)}%
  }{\IfFontExistsTF{SimHei}{%
    \setCJKsansfont{SimHei}[AutoFakeBold=1.8]\typeout{NEU-FONT hei = SimHei (system)}%
  }{\NEU@hei}}
\fi
\setmathfont{texgyretermes-math.otf}
\setCJKmonofont{FandolFang-Regular.otf}[Script=Default]
\providecommand{\songti}{\CJKfamily{\CJKrmdefault}}
\providecommand{\heiti}{\CJKfamily{\CJKsfdefault}}
\newcommand{\NEU@font}[2]{\fontsize{#1bp}{#2bp}\selectfont}
\newcommand{\NEU@fifth}{\NEU@font{10.5}{23}}
\let\NEU@normal\normalsize
\renewcommand{\normalsize}{\NEU@normal\NEU@font{12}{23}%
  \abovedisplayskip=7bp \belowdisplayskip=7bp
  \abovedisplayshortskip=5bp \belowdisplayshortskip=5bp}
\normalsize
\raggedbottom
\setlength{\parindent}{2\ccwd}
\setlength{\parskip}{0pt}
\setlength{\emergencystretch}{1.5em}
\setlength{\textfloatsep}{11.5bp}
\setlength{\intextsep}{7bp}
\setlength{\floatsep}{11.5bp}
\setcounter{secnumdepth}{3}
\setcounter{tocdepth}{2}
\newif\ifNEUexamples
\newif\ifNEUcompact
\newif\ifNEUappendices
\newif\ifNEUouter
\newif\ifNEUback
\newif\ifNEUblue
\newif\ifNEUinner
\newif\ifNEU@inappendix
\newcommand{\NEUexample}[1]{\ifNEUexamples#1\fi}
\AtBeginDocument{%
  \hypersetup{pdftitle={\TitleCN},pdfauthor={\AuthorCN},
    pdfsubject={东北大学本科生毕业设计（论文）}}%
  \ifNEUcompact\@openrightfalse\let\cleardoublepage\clearpage\fi}

% 各章起始页仍有页眉。物理页边距固定，空白页不排页眉页脚。
\renewcommand{\cleardoublepage}{\clearpage
  \if@twoside\ifodd\c@page\else\null\thispagestyle{empty}\newpage\fi\fi}
\renewcommand{\frontmatter}{\cleardoublepage\@mainmatterfalse\pagenumbering{Roman}}
\newcommand{\NEU@header}{%
  \fancyhf{}%
  \fancyhead[L]{\normalfont\songti\NEU@font{10.5}{13}东北大学本科生毕业设计（论文）}%
  \fancyhead[R]{\normalfont\songti\NEU@font{10.5}{13}\nouppercase{\leftmark}}%
  \renewcommand{\headrulewidth}{0.5bp}\renewcommand{\footrulewidth}{0pt}}
\fancypagestyle{neupage}{\NEU@header
  \fancyfoot[C]{\normalfont\NEU@font{10.5}{13}%
    \if@mainmatter-\enspace\thepage\enspace-\else\thepage\fi}}
\fancypagestyle{neudecl}{\NEU@header}
\pagestyle{neupage}
\renewcommand{\chaptermark}[1]{%
  \markboth{\ifNEU@inappendix 附录\fi\thechapter\quad#1}{}}
\renewcommand{\sectionmark}[1]{}
\newcommand{\NEU@chapterfont}{\normalfont\centering\heiti\NEU@font{18}{25}}
\newcommand{\NEU@sectionfont}{\normalfont\raggedright\heiti\NEU@font{14}{23}}
\newcommand{\NEU@subfont}{\normalfont\raggedright\heiti\NEU@font{12}{23}}
\ctexset{
  chapter={name={,},number=\arabic{chapter},aftername=\quad,
    format=\NEU@chapterfont,pagestyle=neupage,beforeskip=18.4bp,afterskip=11.5bp,
    afterindent=true,fixskip=false},
  section={format=\NEU@sectionfont,beforeskip=11.5bp,afterskip=11.5bp,
    aftername=\quad,afterindent=true},
  subsection={format=\NEU@subfont,beforeskip=11.5bp,afterskip=11.5bp,
    aftername=\quad,afterindent=true},
  subsubsection={format=\NEU@subfont,beforeskip=11.5bp,afterskip=11.5bp,
    aftername=\quad,afterindent=true},
  appendix={name={附录,},number=\Alph{chapter}},
  figurename=图,tablename=表,bibname=参考文献,contentsname=目录
}

% 目录只收录章、节、条。标题字号与段落行距按附件 9 目录专门示例。
\renewcommand{\@dotsep}{1.5}
\renewcommand{\@pnumwidth}{2.25em}
\renewcommand{\@tocrmarg}{3em}
\renewcommand*\l@chapter[2]{%
  \par\addpenalty{-\@highpenalty}\vskip 3bp
  \begingroup\normalfont\heiti\NEU@font{14}{21}%
  \@dottedtocline{0}{0em}{1.75em}{#1}{#2}\endgroup\nobreak}
\renewcommand*\l@section[2]{%
  \begingroup\normalfont\songti\NEU@font{12}{18}%
  \@dottedtocline{1}{2em}{2.8em}{#1}{#2}\endgroup}
\renewcommand*\l@subsection[2]{%
  \begingroup\normalfont\songti\NEU@font{12}{18}%
  \@dottedtocline{2}{4em}{3.5em}{#1}{#2}\endgroup}
\newcommand{\NEU@fronthead}[2]{%
  \clearpage\phantomsection\markboth{#1}{}%
  \vspace*{18.4bp}%
  {\centering\NEU@font{18}{25}#2\par}\nobreak\vspace{11.5bp}\@afterindenttrue\@afterheading}
\newcommand{\NEUabstractCN}{%
  \NEU@fronthead{摘要}{\heiti 摘\quad 要}\addcontentsline{toc}{chapter}{摘要}}
\newcommand{\NEUabstractEN}{%
  \NEU@fronthead{Abstract}{\bfseries ABSTRACT}\addcontentsline{toc}{chapter}{ABSTRACT}}
\newcommand{\CNkeywords}[1]{\par\nobreak\vspace{\baselineskip}\noindent{\heiti 关键词：}#1\par}
\newcommand{\ENkeywords}[1]{\par\nobreak\vspace{\baselineskip}\noindent{\bfseries Key words: }#1\par}
\renewcommand{\tableofcontents}{%
  \NEU@fronthead{目录}{\heiti 目\quad 录}%
  \pdfbookmark[0]{目录}{neu.contents}\@starttoc{toc}}
\newcommand{\NEUchapter}[2][]{%
  \chapter*{#2}\ifstrempty{#1}{\markboth{#2}{}\addcontentsline{toc}{chapter}{#2}}%
  {\markboth{#1}{}\addcontentsline{toc}{chapter}{#1}}}

% 图表、公式及正文引用。附录中图、表、式按 A1、A2 单独编号。
\DeclareCaptionFont{neufive}{\normalfont\songti\NEU@fifth}
\DeclareCaptionLabelFormat{neunum}{#1\ifNEU@inappendix\else\nobreakspace\fi#2}
\captionsetup{labelformat=neunum,font=neufive,labelsep=quad,justification=centering,
  singlelinecheck=false,aboveskip=11.5bp,belowskip=11.5bp}
\captionsetup[table]{position=top}
\captionsetup[figure]{position=bottom}
\captionsetup[subfigure]{labelformat=parens,labelsep=space,font=neufive,
  justification=centering,aboveskip=4bp,belowskip=0bp}
% table 环境会在开始后重置字号，此钩子在重置后执行。
\g@addto@macro\@floatboxreset{\ifdefstring{\@captype}{table}{\NEU@fifth}{}}
\AtBeginEnvironment{longtable}{\NEU@fifth}
\newcommand{\figref}[1]{图~\ref{#1}}
\newcommand{\tabref}[1]{表~\ref{#1}}
\newcommand{\formularef}[1]{公式（\ref{#1}）}
\renewcommand{\tagform@}[1]{\maketag@@@{\normalfont（\ignorespaces#1\unskip\@@italiccorr）}}
\let\NEU@oldappendix\appendix
\renewcommand{\appendix}{%
  \clearpage\NEU@oldappendix\NEU@inappendixtrue
  \renewcommand{\thesection}{附\thechapter\arabic{section}}%
  \renewcommand{\thefigure}{\thechapter\arabic{figure}}%
  \renewcommand{\thetable}{\thechapter\arabic{table}}%
  \renewcommand{\theequation}{\thechapter\arabic{equation}}%
  \addtocontents{toc}{\protect\NEUappendixTOC}}
\newcommand{\NEUappendixTOC}{%
  \renewcommand*\l@chapter[2]{\par\addpenalty{-\@highpenalty}\vskip 3bp
    \begingroup\normalfont\heiti\NEU@font{14}{21}%
    \@dottedtocline{0}{0em}{3.7em}{##1}{##2}\endgroup\nobreak}}
\newcommand{\NEU@circle}[1]{\ifnum#1<11\relax\ding{\numexpr171+#1\relax}\else\textcircled{\scriptsize#1}\fi}
\setlist[enumerate,1]{label=(\arabic*),leftmargin=4em,labelwidth=1.6em,labelsep=.4em,
  align=left,topsep=0pt,itemsep=0pt,parsep=0pt,partopsep=0pt}
\setlist[enumerate,2]{label={\protect\NEU@circle{\arabic*}},leftmargin=2em,
  topsep=0pt,itemsep=0pt,parsep=0pt,partopsep=0pt}
\counterwithout*{footnote}{chapter}
\MakePerPage{footnote}
\renewcommand{\thefootnote}{\protect\NEU@circle{\arabic{footnote}}}
\renewcommand{\footnoterule}{\kern-5bp\hrule width .30\paperwidth height 1bp\kern4bp}
\renewcommand{\footnotesize}{\normalfont\songti\NEU@fifth}
\renewcommand{\@makefntext}[1]{\noindent\makebox[1.6em][l]{\@thefnmark}#1}

% GB/T 7714—2005。无正文引用时不启动空数据库，便于从空白模板开始写作。
\citestyle{super}
\newcommand{\inlinecite}[1]{\begingroup\NAT@superfalse\NAT@set@cites\let\NAT@space\relax\citep{#1}\endgroup}
\renewcommand{\bibsection}{\NEUchapter{参考文献}}
\renewcommand{\bibfont}{\normalfont\songti\normalsize}
\setlength{\bibsep}{0pt}
\renewcommand{\bibnumfmt}[1]{[#1]\hfill}
\urlstyle{same}
\newif\ifNEU@cited
\pretocmd{\NAT@citexnum}{\global\NEU@citedtrue}{}{\NEU@citedtrue}
\newcommand{\NEUreferences}[1]{%
  \ifNEU@cited
    \bibliographystyle{gbt7714-2005-numerical}\bibliography{#1}%
  \else
    \NEUchapter{参考文献}%
  \fi}
\input{front/titlepages.tex}
\endinput
