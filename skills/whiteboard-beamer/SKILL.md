---
name: whiteboard-beamer
description: "Create or edit portable single-file XeLaTeX Beamer slides with a 4:3 canvas, 10pt text, wider lists, bold titles, a white canvas, transparent black-outline boxes with gray shadows, and blue links. Use for whiteboard-beamer, 纯白 Beamer, or this saved template; not for PowerPoint or unrelated presentation styles."
---

# Whiteboard Beamer

Produce editable `.tex` slides and a compiled PDF using the saved whiteboard
template. This is a native Beamer skill, not an Artifact Template Gallery item.

## Template and style

Use the bundled standalone `assets/main.tex`. When editing an existing deck
or a user-specified template master, read and edit that source in place.
All template-specific style settings are embedded in that single TeX file.
Do not load or copy the legacy `whiteboard-beamer.sty`. Do not overwrite a
template master when making an ordinary new deck.

## Defaults

- Use Beamer's default 4:3 canvas (128 x 96 mm), a 10pt class size, and
  7mm left/right text margins. Keep the native title page and font hierarchy.
  Set `title` and `frametitle` to
  `series=\bfseries` with `\setbeamerfont`, without changing their sizes.
  Keep `subtitle` at `series=\mdseries` to avoid inherited boldness.
  Do not restore the former A5 geometry, 36bp
  margins, manual spacing, or long lists of color/font settings unless asked.
- Use native list indents of `1.5em`, `1.25em`, and `1.25em` for levels 1-3;
  set `\labelwidth` to `\leftmargini-\labelsep`. Keep Beamer's list and overlay
  handling intact; do not replace it with `enumitem` or redefine `\item`.
  Size tables and figures inside lists to the local `\linewidth`, not the
  outer `\textwidth`. Split crowded frames rather than using blanket shrinking.
- Use `dove` for black text on white and hide navigation symbols. Keep boxes
  transparent with thin black borders and light gray drop shadows outside.
  Load `tcolorbox`'s `skins` library and use `enhanced jigsaw`,
  `opacityback=0`, `opacitybacktitle=0`, `boxrule=.4pt`, `titlerule=0pt`,
  and `drop shadow={black!30!white}`. This skin clips shadows out of the
  interior; ordinary `standard` can leave a black fill under transparent
  backgrounds, while `standard jigsaw` does not draw these shadows.
- Make internal links, citations, and web URLs blue with
  `\hypersetup{colorlinks=true,allcolors=blue}`; do not use `hidelinks`.
  Keep explanatory TeX comments short and in English.
- Provide `theorem`, `lemma`, `proposition`, `assumption`, and ordinary
  `proof`/`block` environments. Beamer supplies the first two; declare the
  latter two with `\newtheorem` sharing `theorem`'s counter. The block template
  also applies to example/alert blocks and proofs. Keep theorem body upright
  so Chinese remains Song-style; math styling is unaffected.
- Keep a centered, unnumbered cover and centered `current/total` body footer.
  Put affiliation, seminar and venue as lines in the normal `\institute`
  field; do not add custom title-page or per-field sizing macros.
- Keep the portable font setup: `ctex[UTF8,fontset=fandol,scheme=plain]`,
  `newpxtext/newpxmath`, `professionalfonts`, `serif`, `noamssymb`, and
  `\PassOptionsToPackage{no-math}{fontspec}`. No system fonts or font uploads.
  Do not mix in `unicode-math` or `\setmathfont`. Use `\mathbf` for bold Latin
  and `\boldsymbol` or `bm` when bold Greek/general symbols are needed.

## Use

Copy only the standalone main TeX file into the requested project directory.
The build helper is optional, not a source dependency. Do not split styling
back into a separate custom package unless the user explicitly requests it.
If a destination is unspecified, use a descriptively named subdirectory of
the current workspace. Respect filesystem permissions and preserve existing
work. Replace the example
frames with the user's actual content; do not inherit the example title,
author, institution or date. When these are unknown, leave explicit editable
fields rather than inventing affiliations. Keep content and notation faithful
to supplied material.

Build with XeLaTeX, two passes, using `-no-shell-escape -halt-on-error`.
Use the current LaTeX editor's compile workflow when editing an open document;
keep its source and preview in place. Do not create a replacement for it.
For a requested distributable PDF, the optional local build helper compiles
`main.tex`, stores intermediate files under
`build/` and writes `main.pdf`. If using another source filename, adapt the
helper accordingly. On Overleaf select XeLaTeX and use a TeX Live environment
containing `ctex`/Fandol, `newpx` with their font dependencies, and `tcolorbox`
with its `skins` library. A standard
complete installation provides these resources; a minimal or future release
may need the corresponding distribution packages. No font upload is required.

Check that Chinese, English and math fonts embed, and inspect rendered pages
for overflow and missing glyphs before handing off. Do not silently reintroduce
system Palatino/Songti SC or absolute font paths. If TeX packages are unavailable,
report the missing package rather than claiming the template is dependency-free.
Do not create a PPTX, Space, automation, or API integration for this workflow.
Local XeLaTeX needs no model/API access. AI authoring in Codex still uses the
normal conversation allowance; do not promise that the entire AI workflow is free.
