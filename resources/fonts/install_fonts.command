#!/bin/bash
# Install the thesis fonts for the current macOS user, without replacing fonts.
set -euo pipefail

FONT_DIR="$(cd "$(dirname "$0")" && pwd)"
DEST_DIR="$HOME/Library/Fonts"
export PATH="/opt/homebrew/bin:/usr/local/bin:/Library/TeX/texbin:$PATH"

case "${1:-}" in
    "") check_only=0 ;;
    --check) check_only=1 ;;
    *) echo "用法：$0 [--check]" >&2; exit 2 ;;
esac

if [[ -t 0 && $check_only == 0 ]]; then
    trap 'read -r -p "按回车关闭窗口…" _ || true' EXIT
fi

families=""
if command -v fc-list >/dev/null 2>&1; then
    families=$(fc-list --format '%{family}\n' | tr ',' '\n')
fi

installed=0
missing=0
check_font() {
    local name="$1" family="$2" file="$FONT_DIR/$1" dest="$DEST_DIR/$1"
    if [[ ! -s "$file" ]]; then
        echo "缺少字体文件：$name" >&2
        return 1
    fi
    if command -v fc-scan >/dev/null 2>&1; then
        if ! fc-scan --format '%{family}\n' "$file" | tr ',' '\n' | grep -Fx "$family" >/dev/null; then
            echo "字体名称与 $family 不符：$name" >&2
            return 1
        fi
    fi
    if grep -Fxq "$family" <<< "$families" || cmp -s "$file" "$dest" ||
       [[ -s "/System/Library/Fonts/Supplemental/$name" ]]; then
        echo "已安装：$family"
    elif [[ -e "$dest" || -L "$dest" ]]; then
        echo "同名文件与项目版本不同，已保留，请检查：$dest" >&2
        return 1
    elif (( check_only )); then
        echo "未检测到：$family"
        missing=$((missing + 1))
    else
        mkdir -p "$DEST_DIR"
        cp -n "$file" "$dest"
        cmp -s "$file" "$dest" || return 1
        echo "已安装到用户字体目录：$family"
        installed=$((installed + 1))
    fi
}

check_font 'simsun.ttc' SimSun
check_font 'simhei.ttf' SimHei
check_font '楷体_GB2312.ttf' KaiTi_GB2312
check_font '仿宋_GB2312.ttf' FangSong_GB2312
# The historical file in legacy/ is not a Times New Roman font.
if [[ -s "/System/Library/Fonts/Supplemental/Times New Roman.ttf" ]] ||
   grep -Fxq 'Times New Roman' <<< "$families"; then
    echo "已安装：Times New Roman"
else
    echo "未检测到 Times New Roman，请通过系统或授权来源安装。" >&2
    missing=$((missing + 1))
fi

if (( missing )); then
    echo "仍有 $missing 种字体未检测到。"
    exit 1
fi
if (( installed )); then
    echo "新增 $installed 种字体，请重启 VS Code 后再编译。"
fi
