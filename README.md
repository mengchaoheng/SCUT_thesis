# 华南理工大学硕士、博士学位论文 LaTeX 模板

本模板基于 [alwintsui](https://github.com/alwintsui/scutthesis) 和 [yecfly](https://github.com/yecfly/scut-thesis) 的工作改编。

> Note: **为什么需要这个模板？** 写论文用 Word 还是 LaTeX，选自己顺手的就好。如果你习惯用 LaTeX，这份模板已经按华工学位论文的撰写要求设置了章节标题、图表编号和参考文献格式，省去了从头排版的功夫。可以先看看[编译示例](scutthesis.pdf)，了解论文结构和排版效果。示例使用默认的草稿封面，正式封面请参照[封面制作说明](cover_file/README.md)制作。

> Note: **模板还有哪些不足？** 这份模板已经有多届同学使用。随着历年修订，代码里也积累了一些重复的设置和旧版写法，给后续维护带来了不便。为了尽量不影响正在使用模板的同学，我们会逐步整理这些代码。欢迎熟悉 LaTeX 的同学一起改进，也欢迎大家通过 [GitHub Issues](https://github.com/mengchaoheng/SCUT_thesis/issues) 反馈问题。

除了学位论文，以下衍生模板也可以用于课程学习、开题和答辩等场合。

1.[华南理工大学硕/博士课程论文LaTeX模板](https://github.com/mengchaoheng/SCUT_course)

2.[华南理工大学Beamer模板](https://github.com/mengchaoheng/SCUT_beamer)：将用其他模板写好的latex源码整理出来，一键生成幻灯片。

3.[华南理工大学研究生学位（毕业）论文开题报告、中期考核LaTeX模板](https://github.com/mengchaoheng/SCUT_Report_Latex)

4.[华南理工大学研究生学位（毕业）论文文献综述LaTeX模板](https://github.com/mengchaoheng/SCUT_Review_Latex)

[快速使用](#快速使用) · [封面制作](cover_file/README.md) · [参考文献](#参考文献管理) · [模板资源](#模板资源) · [常见报错解决思路](#常见报错解决思路)

## 快速使用

首次使用建议先编译默认草稿，确认能生成 PDF 后再替换章节内容。草稿模式无需准备封面文件。

**初次使用 LaTeX**，可以边写边查[中文入门教程](resources/tutorials/lshort-zh-cn.pdf)。第 1 章介绍源文件结构与编译，第 3 章介绍标题、插图和表格，第 4 章介绍数学公式。习惯阅读英文的同学可查阅[英文版](resources/tutorials/lshort.pdf)，其中图文排版和公式分别在第 2、3 章。

[旧版模板说明](resources/tutorials/scutthesis说明.pdf)介绍了 LyX 与 XeLaTeX 配合排版的做法，供使用旧模板的同学参考。当前模板的编译和字体配置请按下文操作，封面制作请参阅[封面说明](cover_file/README.md)。

### 1. 打开或导入项目

**本地使用**请下载并解压整个仓库，安装 [TeX Live](https://www.tug.org/texlive/)（macOS 可选 MacTeX）。下文的“项目根目录”指包含 [scutthesis.tex](scutthesis.tex) 的文件夹。**在线使用**可直接选择 Overleaf，跳过本地安装和字体检查。

| 使用方式 | 如何开始 |
| --- | --- |
| VS Code | 安装 LaTeX Workshop 插件，通过“文件 → 打开文件夹”打开项目根目录，自动加载[项目配置](.vscode/settings.json)。 |
| TeXstudio | 打开主文件 `scutthesis.tex`，在 `Options → Configure TeXstudio → Build` 中选择 XeLaTeX 和 Biber。 |
| 脚本或终端 | 用文件管理器或终端进入项目根目录，无需导入编辑器。 |
| Overleaf | 打开[在线模板](https://www.overleaf.com/latex/templates/scut-thesis/bgybznvkjdfx)，或将 [overleaf 分支](https://github.com/mengchaoheng/SCUT_thesis/tree/overleaf) 的 ZIP 文件导入新项目。选择 XeLaTeX 编译器。 |

### 2. 检查并安装字体（本地）

中文正文使用宋体（SimSun），各级标题使用黑体（SimHei），正文中的西文字母和数字使用 Times New Roman。行内公式（`$...$`）和行间公式（如 `equation`）沿用 TeX Live 提供的 Computer Modern 数学字体。

在项目根目录运行下表中的命令。带 `--check` 仅检查字体，去掉该参数可为当前用户安装缺失的字体。脚本逐一检查 Times New Roman 的常规、粗体、斜体和粗斜体，跳过系统已有的字形。

| 系统 | 仅检查字体 | 安装缺失字体 |
| --- | --- | --- |
| Windows 10（1809 起）及 Windows 11 | `.\resources\fonts\install_fonts_windows.bat --check` | 双击 [install_fonts_windows.bat](resources/fonts/install_fonts_windows.bat)，安装后注销并重新登录 |
| macOS | `./resources/fonts/install_fonts_macos.command --check` | 双击 [install_fonts_macos.command](resources/fonts/install_fonts_macos.command)，安装后重启编辑器 |
| Linux（需 Fontconfig） | `bash resources/fonts/install_fonts_macos_linux.sh --check` | 去掉左侧命令末尾的 `--check` 后运行 |

<details>
<summary>字体来源、系统要求与旧稿兼容性</summary>

Windows 启动器仅为本次 PowerShell 进程设置 `RemoteSigned`。若系统策略禁止运行脚本，可在 [fonts](resources/fonts/) 中右键单击缺少的字体文件，选择“安装”。macOS 通过系统自带的 `osascript` 调用 AppKit，无需安装 Node.js 或 Fontconfig。

Times New Roman 2.82 来自[维护者提供的测试包](https://github.com/user-attachments/files/36701407/Times-New-Roman-fonts.zip)，原始安装包为 [times32.exe](https://sourceforge.net/projects/corefonts/files/the%20fonts/final/times32.exe/download)。使用前请阅读[字体许可协议](https://corefonts.sourceforge.net/eula.htm)。旧稿若使用 `\kaiti` 或 `\fangsong`，请在导言区自行配置相应字体和命令。

</details>

### 3. 编译并查看 PDF

按第 1 步选择的方式编译主文件 `scutthesis.tex`。本地编译完成后，打开项目根目录中的 `scutthesis.pdf`。

| 使用方式 | 编译操作 |
| --- | --- |
| VS Code | 打开主文件，在 TeX 侧栏选择 `Build LaTeX project`，完成后选择 `View LaTeX PDF`。后续保存时会自动编译。 |
| TeXstudio | 在主文件中执行“构建并查看”。 |
| 脚本或终端 | Windows 双击 [all.bat](all.bat)，macOS 双击 [all.command](all.command)，或在项目根目录运行 `latexmk -xelatex -synctex=1 scutthesis.tex`。 |
| Overleaf | 点击“重新编译”，在右侧预览或下载 PDF。 |

### 4. 填写论文信息与正文

在 [scutthesis.tex](scutthesis.tex) 开头选择硕士或博士对应的草稿配置，两组合计只启用一行 `\documentclass`。填写题目、作者等信息，在 [chapter/](chapter/) 中修改摘要和各章正文。新增章节时，在主文件中按顺序添加对应的 `\include`。

送审、电子归档或双面打印前，请按[封面制作说明](cover_file/README.md)选择模板、手动导出 PDF 并切换封面选项。也可以使用自行制作的封面。

> [!WARNING]
> 封面模板于 2026 年依据[研究生院公开资料](https://www2.scut.edu.cn/graduate/xwsq/list2.htm)整理，尚未逐一验证各类学位的送审和归档流程，难免有疏漏。**正式提交前，请对照学校和学院的最新要求，多次核对最终 PDF。** 盲审时还需检查正文、致谢和 PDF 属性中的身份信息。欢迎通过 [GitHub Issues](https://github.com/mengchaoheng/SCUT_thesis/issues) 反馈问题。

## 本地编译与排查

### VS Code 操作

在 TeX 编辑器中右键可编译项目或从光标位置跳到 PDF。双击内置 PDF 查看器中的正文可跳回源文件。若只想手动编译，将 `latex-workshop.latex.autoBuild.run` 改为 `never`。

若同一窗口打开了多个根文件夹，请将右键菜单和双击反查这两项窗口级设置写入 `.code-workspace` 的 `settings`，或单独打开模板根目录。更多用法见 [VS Code 配置讨论](https://github.com/mengchaoheng/SCUT_thesis/discussions/6)。

### 编译输出与清理

项目提供的 VS Code 配置、编译脚本和上面的终端命令都通过 `latexmk` 读取 [.latexmkrc](.latexmkrc)，按需运行 XeLaTeX 和 Biber。建议使用 `latexmk` 4.75 或更新版本。

| 输出位置 | 内容 |
| --- | --- |
| `scutthesis.pdf` | 编译生成的论文 |
| `scutthesis.synctex.gz` | 源码和 PDF 之间的位置映射，保留在 PDF 旁以支持双向跳转 |
| `build/` | 编译日志、目录和参考文献等辅助文件，各章的 `.aux` 位于 `build/chapter/` |

在项目根目录运行 `latexmk -c scutthesis.tex` 或在 Windows 下双击 [clean.bat](clean.bat) 可清理辅助文件并保留 PDF。若需完全重建，停止编译后删除仅存放编译产物的 `build/`，再重新编译。

## 参考文献管理
两种方法：

1.找到你想引用的文献，通常文献网页提供一个`引用`/`Cite`功能，点击后会得到一些常用的引用格式，但这些通常不符合我们的格式要求。很自然的想到把该文献的信息用统一的格式存储下来，BibTeX就是这样的东西。所以在网页找到包含该文献所有信息的BibTex格式文件，下载下来（一篇论文一个bib文件），统一保存到一个xxx.bib文件里，然后在论文中使用该xxx.bib文件（汇总了很多论文的bib文件）。例如模板文件夹里的`biblibrary/MyLibrary.bib`文件。保存有很多篇文章信息，其中一篇为：
```
@article{Vasile_2020,
  title = {Reactive Sampling-Based Path Planning with Temporal Logic Specifications},
  author = {Vasile, Cristian Ioan and Li, Xiao and Belta, Calin},
  date = {2020-07-01},
  journaltitle = {The International Journal of Robotics Research},
  volume = {39},
  number = {8},
  pages = {1002--1028},
  publisher = {{SAGE Publications Ltd STM}},
  issn = {0278-3649},
  url = {https://doi.org/10.1177/0278364920918919},
  urldate = {2021-10-08},
  langid = {english}
}
```
这是一篇在[The International Journal of Robotics Research](https://doi.org/10.1177/0278364920918919)的文章，点击`More`->`Cite article`，它提供了两种，一种是现成的，格式通常不满足需求。另一种是`Download to reference manager`，提供了很多格式，在`Select your citation manager software:`选择`BibTeX`。下载好文件后，把里面的内容复制到一个xxx.bib文件里，每篇文章空行隔开。该xxx.bib文件里每篇文章第一项内容不能重复，可以理解为它的id，也是在论文中引用该文献的句柄。如上面`Vasile_2020`。目前我见过所有的论文都可以在文献网页、搜索网站等地方下载`BibTeX`。例如谷歌学术搜索结果页可以直接点击下载。注意到上面例子中下载的文件里包含了摘要的内容，有时属于冗余信息，可以删除。

2.上面的方法较为原始，随着论文越来越多，手动维护一个bib文件过于复杂，并且很多文献bib文件很多冗余信息，每次手动删减很麻烦。所以催生了很多工具进行管理，即参考文献管理软件。常见如zotero，endnote等。可以自动导出bib文件，还可以方便地对文献进行引用、阅读、分类、共享、多端同步等等。

参考文献管理软件推荐使用开源的zotero，使用其他文献管理软件如endnote当然也可以，重点是导出bib文件。觉得费时间就手动创建一个后缀名为.bib的文件，然后直接在文献页面复制BibTeX数据到该.bib文件，手动维护该文件，最后在`scutthesis.tex`文件里使用即可。

> **Note:** 百度：BibTeX 是一种文件格式，也是一个制作这种文件的工具（软件）。这种文件用于描述和处理引用列表，通常情况下与LaTeX文档结合使用。它是一种专门的参考文献管理系统，允许用户通过编写.bib后缀名的文本文件来存储参考文献信息。这些文件可以包含引用的元数据，如作者、标题、期刊等信息，并且可以通过BibTeX命令行工具或集成在LaTeX编辑器中的插件来进行管理和更新。BibTeX的使用方式通常是创建一个.bib文件，然后将其导入到LaTeX文档中，这样LaTeX就可以自动生成相应的引用列表。

> **Note:** 维基百科：BibTeX is both a bibliographic flat-file database file format and a software program for processing these files to produce lists of references (citations). The BibTeX file format is a widely used standard with broad support by reference management software.

本模板最主要的改动是参考文献使用BibLaTeX（Biber）包，而不是原来的BibTeX（仍然使用这种格式，但不再使用这种软件/程序），因此不再需要.bst文件。具体词汇含义可查看百科词条[BibTeX](https://en.wikipedia.org/wiki/BibTeX)和[Biber](https://en.wikipedia.org/wiki/Biber_(LaTeX))。在这项改动之后，参考文献部分的格式符合国标gb7714-2015，当然要注意进行适当的设置，因为根据学校的论文撰写规范，有的信息是不需要显示在参考文献著录里的。每年都有同学提问为什么参考文献的显示和学校发布的撰写规范有一点点不同，详情到issue和讨论区查看，但简而言之，目前的默认设置是可以用的，已经连续用了那么多届都没问题。感兴趣的同学可以查看biblatex包的[使用说明](resources/package_docs/biblatex-gb7714-2015.pdf)，[宏包文档](resources/package_docs/)文件夹还有其他包的使用说明。而大部分同学不需要关心这些。


> **Note:** 由于有一些数据信息是不需要在参考文献列表中显示，所以复制或从文献管理软件导出文献的元数据时，记得只选择必要的数据而剔除冗余的数据。虽然多出的信息有时候更好看，送审和学校审核也可能可以顺利通过，但为了避免麻烦，最好去除doi等多余信息。

> **Note:** zotero的强大不需要我做介绍，强烈建议同学们花点时间学习使用。

## 模板资源

### 资源目录

| 目录 | 内容 |
| --- | --- |
| [guidelines](resources/guidelines/) | 学校规范与评审模板，旧版资料见 [archive](resources/guidelines/archive/) |
| [standards](resources/standards/) | GB/T 7714—2015 参考文献著录规则 |
| [fonts](resources/fonts/) | 字体与安装脚本 |
| [tutorials](resources/tutorials/) | LaTeX 入门教程和旧版模板说明 |
| [package_docs](resources/package_docs/) | 宏包使用说明 |
| [math_fonts](resources/math_fonts/) | 数学字体测试与排版对照 |
| [matlab_plots](resources/matlab_plots/) | MATLAB 绘图脚本、数据与导出示例 |

### 学校文件来源

| 仓库文件 | 研究生院官方来源（2022 年 11 月 22 日） |
| --- | --- |
| [华南理工大学研究生学位论文撰写规范（2022 年 11 月修订）](resources/guidelines/华南理工大学研究生学位论文撰写规范（2022年11月修订）.doc) | [研究生院发布页](https://www2.scut.edu.cn/graduate/2022/0223/c15624a460943/page.htm) |
| [单盲评审学位论文模板](resources/guidelines/单盲评审学位论文模板.docx) | [官网下载（DOCX）](https://www2.scut.edu.cn/_upload/article/files/f0/3b/de68d4924975ad748399d6d82b25/4af06bd1-5af7-42cf-a030-88c12b7518ef.docx) |
| [双盲评审学位论文模板](resources/guidelines/双盲评审学位论文模板.docx) | [官网下载（DOCX）](https://www2.scut.edu.cn/_upload/article/files/f8/60/c98e12a0461da0d33717cc242924/60890606-48ab-4ee4-994a-a9cc0111a5e5.docx) |

## 常见报错解决思路

编译时如提示缺少字体，请按[检查并安装字体](#2-检查并安装字体本地)中的说明运行带 `--check` 的命令，确认缺少哪些字体。去掉 `--check` 即可安装缺失的字体。

1. 语法错误，这种借助百度、谷歌很容易解决，按照 LaTeX 的规范去写就好。

2. 和参考文献有关的错误，记住一定检查好 `.bib` 文件，而 `.bib` 文件来源于参考文献管理软件如本文推荐的 Zotero，又或者来源于自己手动建立的文件。一定要设置好导出选项以及格式，同时要设置好编译选项，选择 Biber（区别于常见的 BibTeX）。

3. 编译器问题，使用 TeXstudio 时请检查 `Options -> Configure TeXstudio -> Build`。使用 VS Code 时，请确认打开了项目根目录并选中了 `scutthesis.tex`。若找不到编译命令，可从终端运行 `code .`。若遇到路径或文件占用问题，可尝试使用纯英文路径并暂停网盘同步。

4. 其他问题，关闭正在查看的 PDF，按照上文[编译输出与清理](#编译输出与清理)清理辅助文件后重新编译。TeXstudio 用户也可选择 `Tools -> Clean Auxiliary Files`。

5. 辅助文件出现在源文件旁时，请检查是否直接调用了 XeLaTeX，或使用了旧版 `latexmk`。如需将辅助文件集中放在 `build/`，请使用项目提供的编译脚本或 VS Code 编译配置，建议使用 `latexmk` 4.75 或更新版本。

6. 若提示 `Missing cover PDF`，请对照[封面制作说明](cover_file/README.md)，检查 `scutthesis.tex` 开头的封面选项与 `cover_file/local/` 下的 PDF 文件名是否对应。写初稿时可选用草稿模式，无需准备封面 PDF。

确保以上几方面没问题的话，基本就可以愉快的写论文了。

## 贡献者

按加入时间顺序：
  * [mengchaoheng](https://github.com/mengchaoheng)
  * [Komari-Koshigaya](https://github.com/Komari-Koshigaya)
  * [zhuohoudeputao](https://github.com/zhuohoudeputao)
  * [PlexusChen](https://github.com/PlexusChen)

欢迎大家加入维护团队！！！
