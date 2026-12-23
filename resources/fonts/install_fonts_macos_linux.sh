#!/bin/bash
# Install only missing faces for the current user.
set -euo pipefail
src="$(cd "$(dirname "$0")" && pwd)"
case "${1:-}" in
    ""|--check) ;;
    *) echo "用法：$0 [--check]" >&2; exit 2 ;;
esac

case "$(uname -s)" in
    Darwin)
        dest="$HOME/Library/Fonts"
        # AppKit reports actual faces. Trait bits 1 and 2 mean italic and bold.
        faces=$(/usr/bin/osascript -l JavaScript <<'JS'
ObjC.import('AppKit')
const manager = $.NSFontManager.sharedFontManager
const found = []
for (const name of ['SimSun', 'SimHei', 'Times New Roman']) {
    const members = ObjC.deepUnwrap(manager.availableMembersOfFontFamily(name)) || []
    for (const member of members) found.push(name + ':' + (member[3] & 3))
}
found.join('\n')
JS
)
        ;;
    Linux)
        dest="${XDG_DATA_HOME:-$HOME/.local/share}/fonts"
        command -v fc-list >/dev/null || { echo "请先安装 Fontconfig。" >&2; exit 1; }
        faces=$(fc-list --format '%{family}|%{weight}|%{slant}\n' |
            awk -F'|' '{ n=split($1,f,","); for(i=1;i<=n;i++)
                print f[i] ":" (($2 >= 180 ? 2 : 0) + ($3 > 0 ? 1 : 0)) }')
        ;;
    *) echo "仅支持 macOS 和 Linux" >&2; exit 2 ;;
esac

missing=0
changed=0
ensure_face() {
    local file="$1" family="$2" traits="$3" label="$2${4:-}"
    if grep -Fxq "$family:$traits" <<< "$faces"; then
        echo "已安装：$label"
    elif [[ ${mode:-} == --check ]]; then
        echo "未检测到：$label"; missing=1
    elif [[ -e "$dest/$file" || -L "$dest/$file" ]]; then
        echo "未识别字体，已保留同名文件：$dest/$file" >&2; missing=1
    else
        mkdir -p "$dest"
        cp -n "$src/$file" "$dest/$file"
        echo "已复制：$label"; changed=1
    fi
}
mode="${1:-}"
ensure_face simsun.ttc SimSun 0
ensure_face simhei.ttf SimHei 0
ensure_face times.ttf 'Times New Roman' 0 ' Regular'
ensure_face timesbd.ttf 'Times New Roman' 2 ' Bold'
ensure_face timesi.ttf 'Times New Roman' 1 ' Italic'
ensure_face timesbi.ttf 'Times New Roman' 3 ' Bold Italic'
if (( changed )); then
    if [[ "$(uname -s)" == Linux ]]; then fc-cache -f "$dest"; fi
    echo "请重启编辑器并运行 --check 复核。"
fi
exit "$missing"
