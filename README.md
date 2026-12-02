# Whiteboard Beamer

> **Simplicity is the path to both depth and generality**

A portable, single-file XeLaTeX Beamer template with Chinese support,
Palatino-style text and mathematics, 10pt body text, wider lists,
bold titles, and a white canvas.
Includes an installable Codex skill and a compiled six-page example.

纯白、单文件、跨平台的 Beamer 模板，附带 Codex Skill 和编译样例。
制作报告只需一个 `main.tex`，无需自定义 `.sty` 或上传字体文件。

## Preview / 样例

![Title page](examples/title.png)

![Nested lists](examples/lists.png)

![Theorem boxes](examples/theorems.png)

[完整样例 PDF](main.pdf) · [模板和样例源码](main.tex)

`main.tex` 同时是可编辑模板与完整示例，包含封面、研究问题、数学公式、
Assumption、Lemma、Proposition、Theorem 和 Proof，以及内部跳转和网页链接。
其中的标题、姓名、单位均为待替换的示例字段。

## Style / 样式

- Beamer 默认的 4:3 页面；正文类字号为 10pt，较原版略小。
- 左右页边距为 7mm；三级列表缩进依次为 1.5em、1.25em、1.25em，
  减少嵌套列表的空白，让正文、表格和公式有更多可用宽度。
- 列表内的表格和图片按局部 `\linewidth` 排版；保留原生逐条显示功能。
- 封面标题与 frame title 自动加粗；副标题、作者和单位保持正常字重。
- 纯白底、黑色文字，内部跳转、引用和网页链接统一使用蓝色。
- 所有 block 和数学环境使用透明底、黑色细外框与右下方浅灰阴影。
  阴影仅位于外框之外，框内没有标题色块、内部横线或灰色填充。
- 中文使用 Fandol 宋体风格字体，英文和数学使用 `newpxtext` / `newpxmath`
  的 Palatino 风格字形；它们不是 Mac 系统宋体或 Palatino 的同一字库。
- 封面居中且不计页码，正文页码居中显示 `当前帧/正文总帧数`。
- 说明性 TeX 注释使用简洁英文。

## Quick start / 使用模板

1. 复制 `main.tex` 到新项目，修改 `\title`、`\subtitle`、`\author`、
   `\institute` 和 `\date`，替换示例 frame。单位、研讨会和地点可在
   `\institute` 中用 `\\` 分行。
2. 在 Overleaf 中选择 **XeLaTeX**，或使用安装了以下包及字体依赖的 TeX 环境：
   `beamer`、`ctex` / Fandol、`newpx`、`booktabs`、`tcolorbox`（含 `skins`）。
3. 编译两遍，以更新内部链接和总页数：

   ```sh
   xelatex -no-shell-escape -halt-on-error main.tex
   xelatex -no-shell-escape -halt-on-error main.tex
   ```

macOS / Linux 也可在仓库中运行可选脚本：

```sh
sh build.command
```

脚本从 PATH 查找 XeLaTeX，将中间文件放入 `build/`，更新根目录的 `main.pdf`。
只分享 `main.tex` 也能编译，不依赖此脚本、GitHub 或 Codex。
这套模板不依赖操作系统字体，但仍需要 TeX 字体和宏包；极简安装可能需要补装。
不要同时加载 `unicode-math`，也不要重新加入旧版 `.sty`。

## Codex skill / 安装与调用

将仓库里的 `skills/whiteboard-beamer` 整个文件夹复制到 Codex 的个人 skills
目录（通常为 `~/.codex/skills/`，若配置了 `CODEX_HOME` 则使用其 `skills/`）。
如果同名 Skill 已存在，先备份，再替换。无需安装 Skill 也可以直接使用 TeX 模板。

例如，在默认位置尚未安装同名 Skill 时，可从仓库根目录运行：

```sh
mkdir -p ~/.codex/skills
cp -R skills/whiteboard-beamer ~/.codex/skills/
```

在 Codex 中输入：

> 使用 $whiteboard-beamer，把以下内容制作成 Beamer 幻灯片：……

也可以指定输出目录、标题、作者、单位和内容。Skill 的模板资源与根目录
`main.tex` 保持一致，不依赖维护者的 Mac 路径或原始参考报告。

## Files / 文件

```text
main.tex                       Standalone template and example
main.pdf                       Compiled example
build.command                  Optional two-pass local build
examples/title.png             Title preview
examples/lists.png             Nested-list preview
examples/theorems.png          Theorem preview
skills/whiteboard-beamer/
  SKILL.md                     Codex instructions
  agents/openai.yaml           Skill metadata
  assets/main.tex              Same standalone template
  assets/build.command         Same optional build helper
```

本地可能保留旧版 `.sty`、历史编译缓存和 `.DS_Store`，但它们不属于公开仓库，
也不是当前模板的依赖。原始参考报告及个人文件不随仓库发布。

## Math environments / 数学环境

以下四类环境共享连续编号，中文正文保持正体宋体风格：

```latex
\begin{assumption}[Optional title]
  Assumption text.
\end{assumption}

\begin{lemma}
  Lemma text.
\end{lemma}

\begin{proposition}
  Proposition text.
\end{proposition}

\begin{theorem}
  Theorem text.
\end{theorem}
```

`proof`、`block`、`alertblock` 和 `exampleblock` 使用相同的透明黑框与灰色阴影。
粗体拉丁字母可用 `\mathbf`，粗体希腊字母可用 `\boldsymbol`。

本地 XeLaTeX 编译不调用模型或 API。在 Codex 中让 AI 撰写、修改或检查内容，
仍会产生正常的 Codex 用量。
