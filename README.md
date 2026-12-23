# 华南理工大学硕/博士学位论文LaTeX模板

本模板可用于撰写华南理工大学硕/博士学位论文。模板由[alwintsui](https://github.com/alwintsui/scutthesis)以及[yecfly](https://github.com/yecfly/scut-thesis)的模板修改而来。

本模板还衍生出了很多模板：

1.[华南理工大学硕/博士课程论文LaTeX模板](https://github.com/mengchaoheng/SCUT_course)

2.[华南理工大学Beamer模板](https://github.com/mengchaoheng/SCUT_beamer)：将用其他模板写好的latex源码整理出来，一键生成幻灯片。

3.[华南理工大学研究生学位（毕业）论文开题报告、中期考核LaTeX模板](https://github.com/mengchaoheng/SCUT_Report_Latex)

4.[华南理工大学研究生学位（毕业）论文文献综述LaTeX模板](https://github.com/mengchaoheng/SCUT_Review_Latex)

鉴于大家快毕业了才会来本网站查看，所以开题有关的latex模板还需要大家帮忙传播出去给需要的同学。

## 为什么需要此模板
latex和office在写论文、写slides时只是不同的工具，就像是两把菜刀，谁更锋利不重要，谁更顺手才重要。

## 此模板的缺点
写下这部分是希望同学们对latex模板熟悉的话可以帮忙改进。目前对缺点是显而易见的：因为是改自其他模板，难免有很多冗余代码。（但不影响使用，已经连续多届同学证明了它的有效性）

我一直想重新整理，从零开始写一个新的，代码简洁的模板。奈何时间不允许。希望遇到有缘人一起合作！！！

## 预备工作

模板已提供 [VS Code 项目配置](.vscode/settings.json)，无需将配置复制到用户设置。已有用户可保留其他项目需要的全局设置。更多使用经验见 [VS Code 配置讨论](https://github.com/mengchaoheng/SCUT_thesis/discussions/6)。

使用之前可先阅读本文模板编译后生成的使用说明[scutthesis.pdf](https://github.com/mengchaoheng/SCUT_thesis/blob/master/scutthesis.pdf)文件、并有选择性地阅读[《一份（不太）简短的LATEX 2ε 介绍》](https://github.com/CTeX-org/lshort-zh-cn.git) 入门。还可以阅读[教程目录](resources/tutorials/)里的`scutthesis说明.pdf`文件，这是旧模板的文件，可以参考旧模板的东西。

本地编译请安装 [TeX Live](https://www.tug.org/texlive/)（macOS 可安装 MacTeX），确保终端能找到 `latexmk`、`xelatex` 和 `biber`。使用 Overleaf 无需本地安装。

## 模板资源

### 学校文件来源

[`resources/guidelines/`](resources/guidelines/) 下的三份文件均下载自[华南理工大学研究生院官网「学位申请通用文件」栏目](https://www2.scut.edu.cn/graduate/xwsq/list2.htm)，官网发布日期均为 2022 年 11 月 22 日。仓库仅统一了文件名，保留了附件原文。

| 仓库文件 | 官方来源 |
| --- | --- |
| [华南理工大学研究生学位论文撰写规范（2022 年 11 月修订）](resources/guidelines/华南理工大学研究生学位论文撰写规范（2022年11月修订）.doc) | [研究生院发布页](https://www2.scut.edu.cn/graduate/2022/0223/c15624a460943/page.htm) |
| [单盲评审学位论文模板](resources/guidelines/单盲评审学位论文模板.docx) | [官网下载（DOCX）](https://www2.scut.edu.cn/_upload/article/files/f0/3b/de68d4924975ad748399d6d82b25/4af06bd1-5af7-42cf-a030-88c12b7518ef.docx) |
| [双盲评审学位论文模板](resources/guidelines/双盲评审学位论文模板.docx) | [官网下载（DOCX）](https://www2.scut.edu.cn/_upload/article/files/f8/60/c98e12a0461da0d33717cc242924/60890606-48ab-4ee4-994a-a9cc0111a5e5.docx) |

旧版文件保存在 [archive/](resources/guidelines/archive/)，仅供对照。提交论文前请核对研究生院及所在学院的最新要求。

### 资源目录

| 目录 | 内容与用途 |
| --- | --- |
| [guidelines](resources/guidelines/) | 学校原始文件，旧版资料存放在 `archive/`。编译时使用的封面仍放在 [cover_file](cover_file/) |
| [standards](resources/standards/) | 模板采用的 GB/T 7714—2015 参考文献著录规则 |
| [fonts](resources/fonts/) | 中西文字体及 Windows、macOS、Linux 安装脚本 |
| [tutorials](resources/tutorials/) | LaTeX 中英文入门教程和旧版模板说明 |
| [package_docs](resources/package_docs/) | 参考文献、列表和标题等宏包文档 |
| [math_fonts](resources/math_fonts/) | 数学字体的独立测试文件及排版效果对照 |
| [matlab_plots](resources/matlab_plots/) | 绘图脚本、数据及导出示例。在 MATLAB 中将该目录设为当前文件夹后运行 `ICGNC2020plot.m` |

### 字体检查与安装

[文档类](scutthesis.cls)使用宋体（SimSun）排版中文正文，使用黑体（SimHei）排版各级标题。正文中的西文字母和数字使用 Times New Roman，数学公式沿用 TeX Live 提供的默认数学字体。

安装脚本先检查系统中的字体，分别检查 Times New Roman 的常规、粗体、斜体和粗斜体。仅在缺失时才从 `resources/fonts/` 安装对应文件，已有字体不会被替换。请确保有权使用相关字体。

- **Windows 10（1809 及以上）和 Windows 11**：在项目根目录用 PowerShell 运行 `.\resources\fonts\install_fonts_windows.bat --check` 仅检查字体。双击 [install_fonts_windows.bat](resources/fonts/install_fonts_windows.bat) 可为当前用户安装缺少的字体，无需管理员权限。启动器仅为本次 PowerShell 进程指定 `RemoteSigned`，不会永久修改执行策略。脚本不会覆盖同名文件或注册项。安装后请注销并重新登录，再运行检查命令。若系统策略禁止运行 PowerShell 脚本，可右键单击缺少的字体文件，选择“安装”。
- **macOS**：脚本通过系统自带的 `osascript` 运行 JavaScript for Automation（JXA），调用 AppKit 检查字体，无需安装 Node.js。在项目根目录运行 `./resources/fonts/install_fonts_macos.command --check` 仅检查字体。双击 [install_fonts_macos.command](resources/fonts/install_fonts_macos.command) 可安装缺少的字体，已有同名文件不会被覆盖。安装后请重启编辑器。
- **Linux**：需要 Fontconfig。在项目根目录运行 `bash resources/fonts/install_fonts_macos_linux.sh --check` 检查字体，去掉 `--check` 即可为当前用户安装缺少的字体并刷新缓存。

Times New Roman 2.82 的四个文件来自[维护者提供的测试包](https://github.com/user-attachments/files/36701407/Times-New-Roman-fonts.zip)，原始安装包为 [times32.exe](https://sourceforge.net/projects/corefonts/files/the%20fonts/final/times32.exe/download)。请参阅[字体许可协议](https://corefonts.sourceforge.net/eula.htm)。

旧稿若使用 `\kaiti` 或 `\fangsong`，请在导言区自行配置相应字体和命令。

## 快速使用

主文件为 `scutthesis.tex`。选择以下任一方式编译即可生成 `scutthesis.pdf`。

### VS Code 与 LaTeX Workshop

1. 安装 LaTeX Workshop 插件，使用“文件 → 打开文件夹”打开包含 `scutthesis.tex` 的模板根目录，确保 VS Code 能加载 [.vscode/settings.json](.vscode/settings.json)。
2. 打开 `scutthesis.tex`，在 TeX 侧栏选择 `Build LaTeX project`，默认编译方案为 `XeLaTeX + Biber (latexmk)`。完成后选择 `View LaTeX PDF`。
3. 保存 TeX 文件时会自动编译。若只想手动编译，将项目设置中的 `latex-workshop.latex.autoBuild.run` 改为 `never`。

在 TeX 编辑器中右键可编译项目或从光标位置跳转到 PDF 对应位置。在内置 PDF 查看器中双击正文可跳回源文件。

如果同一个 VS Code 窗口中添加了多个根文件夹，双击反查和右键菜单这两项窗口级设置需要写入 `.code-workspace` 的 `settings` 中。也可以单独打开模板根目录，直接使用项目配置。

### 脚本或终端

Windows 下双击 `all.bat`，macOS 下双击 `all.command`。若 PDF 查看器锁定了输出文件，请先关闭该文件。各平台也可以在模板根目录运行以下命令。

```bash
latexmk -xelatex -synctex=1 scutthesis.tex
```

### 编译输出与清理

以上本地编译方式都通过 `latexmk` 读取 [.latexmkrc](.latexmkrc)，按需运行 XeLaTeX 和 Biber。建议使用 `latexmk` 4.75 或更新版本，可运行 `latexmk -v` 查看版本。

| 输出位置 | 用途 |
| --- | --- |
| `scutthesis.pdf` | 根目录下的论文 PDF |
| `scutthesis.synctex.gz` | 记录源码和 PDF 之间的位置映射，与 PDF 放在一起供编辑器双向跳转 |
| `build/` | 存放编译日志、参考文献和目录等辅助文件，保留这些文件可加快增量编译 |
| `build/chapter/` | 存放各章节的 `.aux` 文件 |

项目设置中的 `latex-workshop.latex.outDir` 和 `latex-workshop.latex.auxDir` 分别告诉插件到哪里查找 PDF 和辅助文件。旧版 `latexmk` 回退到原有目录布局或直接调用 XeLaTeX 时，辅助文件可能生成在源文件旁，此时请将 `latex-workshop.latex.auxDir` 改为 `%DIR%`。

Windows 下双击 `clean.bat`，或在模板根目录运行 `latexmk -c scutthesis.tex`，可清理辅助文件并保留 PDF。若需要完全重建，先停止编译，再删除仅存放编译产物的 `build/` 目录并重新编译。`latexmk -c` 可能保留 `.bbl` 文件。

### TeXstudio 与 Overleaf

- **TeXstudio** 可继续使用原有编译流程。在 `Options → Configure TeXstudio → Build` 中选择 XeLaTeX 和 Biber，按模板说明书 `scutthesis.pdf` 图 2-1 配置构建命令。直接调用 XeLaTeX 时不会读取 `.latexmkrc`。
- **Overleaf** 可直接使用 [在线模板](https://www.overleaf.com/latex/templates/scut-thesis/bgybznvkjdfx)，也可以下载 [overleaf 分支](https://github.com/mengchaoheng/SCUT_thesis/tree/overleaf) 的 ZIP 文件后导入。将编译器设为 XeLaTeX。

### 正式封面与送审封面

> [!WARNING]
> 本项目于 2026 年依据[华南理工大学研究生院公布的资料](https://www2.scut.edu.cn/graduate/xwsq/list2.htm)整理并更新了封面模板。整理过程中难免有疏漏，尚未逐一验证各类学位的实际送审和归档流程，请谨慎使用。
>
> **正式提交前，请务必对照研究生院和所在学院的最新要求，反复核对封面内容及最终 PDF。** 如发现问题，欢迎在 [GitHub Issues](https://github.com/mengchaoheng/SCUT_thesis/issues) 反馈。

默认使用内置草稿封面，无需准备 PDF。正式提交或送审时，只需准备当前版本的封面。LaTeX 直接读取 PDF，编译环境无需安装 Word。

1. 在 [封面模板](cover_file/templates/) 中选择对应的学位类型。在 `cover_file/` 下新建 `local/` 文件夹，将所需的 Word 模板复制到这里，保留原件。
2. 填写副本，在 Word 中选择“另存为”或“导出”，将格式设为 PDF，按下表保存到 `cover_file/local/`。也可以使用自行制作的 PDF，文件名和页序须符合下表及[封面制作说明](cover_file/README.md)。
3. 在 [scutthesis.tex](scutthesis.tex) 开头找到硕士或博士组，注释掉原来的草稿声明，取消目标行开头的 `%`。两组合计只启用一行，重新编译后检查封面和摘要首页。

| 版本 | Word → PDF | 文档类选项 |
| --- | --- | --- |
| 单盲送审 | `single.docx` → `single.pdf` | `singleblindcover` |
| 双盲送审 | `double.docx` → `double.pdf` | `doubleblindcover` |
| 正式电子版 | `formal.docx` → `formal.pdf` | `formalcover` |
| 双面打印版 | 复用四页 `formal.pdf` | `printcover` |

[研究生院《华南理工大学研究生学位论文撰写规范》（2022 年 11 月修订）](https://www2.scut.edu.cn/graduate/2022/0223/c15624a460943/page.htm)第 5.2 节第（2）项要求电子版全文合并为一个 PDF，且不留空白页。第 2.1.2 节要求封面部分单面印刷，从中文摘要开始双面印刷。两种模式共用一份四页文件，只有 `printcover` 自动在每页后补一张空白页。

正式版由四份学校附件组成。以学术型硕士为例，中文封面、英文内封、提名页、声明与授权书依次取自附件 7、12、13、14。其他学位类型及各页填写要求见[正式版的逐页来源与构造](cover_file/README.md#正式版的逐页来源与构造)。

单盲和双盲版按[研究生院发布的评审模板](https://www2.scut.edu.cn/graduate/xwsq/list2.htm)整理。送审选项只切换封面，请另行核查正文与 PDF 属性中的身份信息。详见[各版本依据和导出步骤](cover_file/README.md)。

> **Note:** 本模板会根据大家的反馈一直更新，我尽量使用保守的策略进行更新，比较大的改动先以注释的形式放在文件里供大家选用，防止弄巧成拙。若每次改了模板，大家下载新模板后直接替换自己的章节文件即可（此时是在一份新的文件夹继续自己的论文）。这是暴力做法，简单便捷。若git高手，应该知道如何操作。我个人的习惯是：fork本模板后clone到本地，新建自己的分支写论文，然后添加本库为上游远程分支，每次本库更新后拉取合并即可。但是对于文件移动等操作，git会认为我们删除了文件再添加文件，合并也不好操作（要解决复杂的冲突）。所以，还是暴力做法好。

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

## 常见报错解决思路：

编译时如提示缺少字体，请先查看[字体检查与安装](#字体检查与安装)。其他常见问题如下。

1.语法错误，这种借助百度、谷歌很容易解决，按照latex的规范去写就好。

2.和参考文献有关的错误，记住一定检查好bib文件，而bib文件来源于参考文献管理软件如本文推荐的zotero，又或者来源于自己手动建立的文件。一定要设置好导出选项以及格式，同时要设置好编译选项biber(区别于常见的bibtex)。

3.编译器问题，使用 TeXstudio 时请检查 `Options -> Configure TeXstudio -> Build`。使用 VS Code 时，请确认打开了项目根目录并选中了 `scutthesis.tex`。若找不到编译命令，可从终端运行 `code .`。若遇到路径或文件占用问题，可尝试使用纯英文路径并暂停网盘同步。

4.其他问题，关闭正在查看的 PDF，按照上文“编译输出与清理”清理辅助文件后重新编译。TeXstudio 用户也可选择 `Tools -> Clean Auxiliary Files`。

确保以上几方面没问题的话，基本就可以愉快的写论文了。

## 贡献者

按加入时间顺序：
  * [mengchaoheng](https://github.com/mengchaoheng)
  * [Komari-Koshigaya](https://github.com/Komari-Koshigaya)
  * [zhuohoudeputao](https://github.com/zhuohoudeputao)
  * [PlexusChen](https://github.com/PlexusChen)

欢迎大家加入维护团队！！！
