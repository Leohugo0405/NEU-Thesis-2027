# 东北大学本科生毕业设计（论文）LaTeX 模板

按《东北大学本科生毕业设计（论文）书写印制规范（2025.10 版）》整理的个人写作模板，包含项目资料中 2027 届电子封皮。学校或学院另发新版封皮、声明或提交要求时，以最新通知为准。

## 在 Overleaf 开始

1. 点 **New Project → Upload Project**，上传整个 ZIP，无需解压。根目录的 `main.tex` 是主文档。
2. 在 **Settings → Compiler** 选择 **XeLaTeX**。使用较新的 TeX Live，点 **Recompile**。自动运行 BibTeX 与交叉引用所需的多轮编译。
3. 先看一次示例，再在 info.tex 修改题名、学院、专业、姓名、导师、学号和日期。双导师请同时填写中英文第二导师。题名、姓名等含 &、%、_、# 等特殊字符时，在字符前加反斜杠。
4. 将 info.tex 中的 \NEUexamplestrue 改为 \NEUexamplesfalse。示例段落、图表、示例文献和关键词都会隐藏，章节标题仍在。**自己的文字写在 \NEUexample{...} 外面**，也可以直接删掉整条示例命令后再写。参照下方的最小例子。
5. 逐章修改 chapters/。在 front/ 中写两种摘要和声明，在 back/ 中写附录、致谢，在 references.bib 中维护文献。增删整章只要调整 main.tex 里的 \input 行和对应文件。

    \chapter{这里写章标题}\label{chap:design}
    \section{这里写节标题}
    这里开始写正文。空一行开始下一段，不用手动敲空格或换行。

    \subsection{这里写条标题}
    此处可引用第~\ref{chap:design}~章中的内容。

## 日常写作

- **关键词**　中文用 \CNkeywords{词一；词二；词三}，英文用 \ENkeywords{term one; term two; term three}，各 3 至 5 个，末尾无标点。英文摘要用 thesis。工科摘要请给出关键数据及评价条件。
- **标题**　中文题目一般不宜超过 24 字，外文一般不宜超过 12 个实词。外封、中文扉页的题名可以分别在 \OuterTitle 和 \InnerTitle 中用 \\ 指定断行。正文按 1、1.1、1.1.1、1.1.1.1 编号，目录只收前三层。章标题要简短，避免页眉文字重叠，目录、正文中的标题应一致。各级标题避免标点和引文。除首章和末章外，章末写本章小结。
- **图和表**　把自己的 PDF、PNG 或 JPG 上传到 figures/。表题在上，图题在下，\label 紧跟 \caption。表格用三线表。坐标轴写明名称和单位。借用图表时用 \caption[简短标题]{标题\protect\cite{文献键}}。跨页表格用 longtable，并在续页写“续表 2.1”。多页图可用 \ContinuedFloat 续编，标题注明“图 2.1（续）”。
- **公式**　用 equation 或 align。正文用 \formularef{eq:sample}、\figref{fig:sample}、\tabref{tab:sample} 自动引用。数字和单位之间可用 \,；例如 $v=2\,\mathrm{m/s}$。源码中的标点按 LaTeX 语法输入。
- **文献**　把从文献管理器导出的 BibTeX 条目放入 references.bib，核对作者、出版信息、大小写与页码。句末写 \cite{key1,key2,key3}，句内写 文献\inlinecite{key1,key3}。按首次引用顺序自动编号，连续编号压缩。数据库里的三条记录取自附件 9，仅供演示。附件 9 建议工科论文至少 40 篇，提交前另核对学院要求。只列正文实际引过的文献，第一条引用出现前参考文献页为空。
- **附录与成果**　不需要附录时设 \NEUappendicesfalse。新附录使用 \chapter{标题}，按附录 A、附录 B 顺序编排，图表及公式使用 A1 等编号。成果目录默认关闭，确有相关成果可在 main.tex 启用。
- **写作与打印**　\NEUcompacttrue 关闭补白，方便屏幕阅读。双面版用 \NEUcompactfalse，空白页不显示页眉或页码。单页示例章节多，所以预览中空白页较多。定稿后核查目录、各章起始页、图表位置、参考文献和字体。

## 常用代码

下面三个片段可以直接粘贴进正文，不需要加 \NEUexample。

    \begin{equation}
      s(t) = vt
      \label{eq:sample}
    \end{equation}

    \begin{figure}[htbp]
      \centering
      \includegraphics[width=.78\linewidth]{figures/sample.pdf}
      \caption{图片标题}\label{fig:sample}
    \end{figure}

    \begin{table}[htbp]
      \centering
      \caption{表格标题}\label{tab:sample}
      \begin{tabular}{ccc}
        \toprule
        组别 & 时间 $\mathrm{(s)}$ & 位移 $\mathrm{(m)}$ \\
        \midrule
        A & 1 & 2 \\
        B & 2 & 4 \\
        \bottomrule
      \end{tabular}
    \end{table}

图片示例需要先上传对应文件。源文件名和路径区分大小写。若引用仍为问号，确认键名和路径对应，并用 Recompile from scratch 重新编译。

## 版式和提交

- 附件 9 第 2 部分与附带示例对应 A4、左 30 mm、其余三边 25 mm、装订线 0、页眉与页脚距边 15 mm。正文小四，固定行距 23 磅。中英文摘要和目录从 I 连排，正文从 1 重新计页，章从奇数页开始。参考文献使用 gbt7714-2005-numerical。
- 外封、中文扉页、英文扉页、声明、中文摘要、英文摘要、目录、正文、结论、参考文献、可选成果目录、附录、致谢、封底依次排列。外封、封底取自附件 10 的橙色原图，文字重新排版。改成 \NEUbluetrue 可用附件 9 的蓝绿色示例。学校统一发放纸质封皮时，可设 \NEUouterfalse 仅输出内页。若只需要去掉封底，设 \NEUbackfalse。
- 中文扉页大标题沿用附件 9 样例。若要求使用规范条文的全称，可在 info.tex 改 \TitlePageHeading。英文关键词标签沿用样例的 Key words。附录示例与结果仅演示格式，不能作为研究数据提交。
- 声明首段保留附件 9 的文字。另根据项目中的东大研字〔2026〕62 号第七条预留了 AI 工具使用披露栏。请按照实际使用情况填写并保留核查记录。打印声明页，亲笔签名、填写日期，再扫描为单页 A4 文件 signed-declaration.pdf，放到 main.tex 旁边。编译自动替换整页，包括原页眉，务必核对扫描内容。若需继续修改声明文字，先移走或改名该 PDF。也可以在本机合并签字页。
- 工程不捆绑商业字体。默认优先选取 fonts/ 的指定文件和环境中可用的宋体、黑体、Times New Roman。若缺失则分别回退到 FandolSong、FandolHei、TeX Gyre Termes。数学符号使用 TeX Gyre Termes Math。字体差异可能改变换行和分页。严格检查字体时可按 fonts/README.txt 配置有权使用的字体，或下载源码后在已安装相应字体的电脑上用 XeLaTeX 编译。日志搜索 NEU-FONT 可查字体选择。
- 提交前替换所有方括号占位信息，检查学号、密级、导师、日期、中英文题目和摘要、引用及签名页，导出单个未加密 PDF。打印按学校要求使用 A4、双面、左侧装订。

## 本机编译

在 main.tex 所在目录运行 latexmk -xelatex main.tex。也可以依次运行 xelatex main、bibtex main、xelatex main、xelatex main。没有正文引用时跳过 BibTeX。

Overleaf 帮助文档
- https://docs.overleaf.com/managing-projects-and-files/uploading-a-project
- https://docs.overleaf.com/getting-started/recompiling-your-project/the-main-document
- https://docs.overleaf.com/troubleshooting-and-support/typesetting-non-latin-languages
