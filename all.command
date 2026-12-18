#!/bin/bash
set -eu
cd "$(dirname "$0")"

# Finder may launch Terminal without the user's shell configuration.
export PATH="$PATH:/Library/TeX/texbin:/opt/homebrew/bin:/usr/local/bin"
for tool in latexmk xelatex biber; do
    if ! command -v "$tool" >/dev/null 2>&1; then
        echo "找不到 $tool，请检查 MacTeX 或 TeX Live 安装及 PATH 设置。" >&2
        exit 1
    fi
done

latexmk -xelatex -synctex=1 -interaction=nonstopmode -file-line-error -halt-on-error scutthesis.tex
echo "编译完成：$PWD/scutthesis.pdf"
