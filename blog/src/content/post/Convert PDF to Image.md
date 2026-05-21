---
title: "Convert tikz Generated PDF to Image"
description: ""
publishDate: "2 Sep 2025"
updateDate: "2 Sep 2025"
tags: ["latex", "tikz"]
---

# Use class `standalone` and [ImageMagick](https://imagemagick.org)

## Create `.tex` File with Class `standalone`

```latex
\documentclass[tikz,border=2pt]{standalone}
\usepackage{tikz}
\begin{document}
\begin{tikzpicture}
  \draw (0,0) circle (1);
\end{tikzpicture}
\end{document}
```

## Compile to PDF

```bash
pdflatex main.tex
```

or

```bash
xelatex main.tex
```

or

```bash
latexmk -xelatex main.tex
```

or

```bash
latexmk -pdflatex main.tex
```

## Command-Line Tools of ImageMagick

> ImageMagick[®](http://tarr.uspto.gov/servlet/tarr?regser=serial&entry=78333969) is a free, [open-source](https://imagemagick.org/script/license.php) software suite, used for editing and manipulating digital images. It can be used to create, edit, compose, or convert bitmap images, and supports a wide range of file [formats](https://imagemagick.org/script/formats.php), including JPEG, PNG, GIF, TIFF, and Ultra HDR.

```bash
convert -density 300 main.pdf pic1.png
```

Parameter:

- `-density 300`: Set the resolution to 300

- Format of output file can be `.png` , `.jpg`,  `.svg`, etc.

![](https://lai-s-image-host.oss-cn-beijing.aliyuncs.com/img/20250902001006770.png)

# Use `dvisvgm` to Export to SVG

Reference: [TEX Wiki dvisvgm](https://texwiki.texjp.org/?dvisvgm)

## Sample `.tex` File that can Present Kanji

```latex
\ifdefined\kanjiskip
  \documentclass[uplatex]{jsarticle}
\else
  \ifdefined\pdfoutput
    \documentclass[latex]{bxjsarticle}
    \usepackage[whole]{bxcjkjatype}
  \else
    \documentclass[xelatex]{bxjsarticle}
    \usepackage{zxjatype}
    \setjamainfont{ipam.ttf}
  \fi
\fi
\usepackage[active,tightpage]{preview}
\begin{document}
\begin{preview}

吾輩は猫である。名前はまだ無い。

どこで生れたかとんと見当がつかぬ。
何でも薄暗いじめじめした所で
ニャーニャー泣いていた事だけは記憶している。
吾輩はここで始めて人間というものを見た。

\end{preview}
\end{document}
```

## Convert upLaTeX Generated DVI File to SVG:

```bash
uplatex hoge.tex
dvisvgm hoge.dvi
```

## Convert XeLaTeX Generated DVX File to SVG:

```bash
xelatex -no-pdf hoge.tex
dvisvgm hoge.xdv
```

## Convert LaTeX Generated DVI File to SVG:

Convert DVI to EPS, then convert EPS to SVG:

```bash
latex hoge.tex
dvips -E -o hoge.eps hoge.dvi
dvisvgm -E hoge.eps
```

If you use dvisvgm to convert a DVI or XDV file to an SVG file, the text data will be preserved. If you use dvisvgm to convert an EPS file to an SVG file, the text data will be lost and you will not be able to copy the strings.

## Use Class `tikzexternalize` to Export to PNG Automatically

## Source Code Sample

```latex
\documentclass{article}
\usepackage{tikz}
\usetikzlibrary{external}
\tikzexternalize[mode=convert with system call]
\tikzset{external/system call={pdflatex \tikzexternalcheckshellescape -halt-on-error -interaction=batchmode -jobname "\image" "\texsource" && convert -density 300 "\image.pdf" "\image.png"}}

\begin{document}
\begin{tikzpicture}
  \draw (0,0) circle (1);
\end{tikzpicture}

Second Picture: \tikz \fill (0,0) circle(5pt);
\end{document}
```

![](https://lai-s-image-host.oss-cn-beijing.aliyuncs.com/img/20250902012623003.png)

## Compile

```bash
pdflatex -shell-escape main.tex
```

Output Files:

![](https://lai-s-image-host.oss-cn-beijing.aliyuncs.com/img/20250902012338074.png)

- `main-figure0.png`:

  ![](https://lai-s-image-host.oss-cn-beijing.aliyuncs.com/img/20250902012201792.png)

- `main-figure1.png`:

  ![](https://lai-s-image-host.oss-cn-beijing.aliyuncs.com/img/20250902012146371.png)
