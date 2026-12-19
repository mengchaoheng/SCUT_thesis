#!/bin/bash
# macOS ships Bash 3.2. Pass paths as arguments, not AppleScript source.
set -eu
cd "$(dirname "$0")"
root=$(pwd -P)
local_dir="$root/local"
degrees=(学术型硕士 专业学位硕士 同等学力硕士 学术型硕士留学生 专业学位硕士留学生 学术型博士 专业学位博士 同等学力博士 博士留学生)
names=(formal single double)

export_pdf() {
    osascript - "$1" "$2" <<'APPLESCRIPT'
on run args
    set sourceFile to POSIX file (item 1 of args) as alias
    set sourceName to name of (info for sourceFile)
    set outputFile to (POSIX file (item 2 of args)) as text
    with timeout of 120 seconds
        tell application "Microsoft Word"
            if exists document sourceName then error "请先保存并关闭 " & sourceName
            open sourceFile read only true add to recent files false
            set doc to document sourceName
            if (full name of doc as alias) is not sourceFile then error "请检查 Word 打开的文件路径"
            try
                set pageTotal to compute statistics doc statistic statistic pages
                save as doc file name outputFile file format format PDF add to recent files false
            on error msg
                close doc saving no
                error msg
            end try
            close doc saving no
            return pageTotal
        end tell
    end timeout
end run
APPLESCRIPT
}

if [[ -t 0 ]]; then
    trap 'read -r -p "按回车关闭窗口…" _ || true' EXIT
fi
echo "华南理工大学学位论文封面"
if [[ -L local ]]; then echo "请使用实际的 local 文件夹。"; exit 1; fi
mkdir -p local
action=1
if [[ -e local/formal.docx || -e local/single.docx || -e local/double.docx ]]; then
    read -r -p "1 补齐缺少的模板   2 导出 PDF [2]   0 退出： " action
    action=${action:-2}
fi
case "$action" in
    0) exit 0 ;;
    1)
        for i in "${!degrees[@]}"; do echo "$((i+1))  ${degrees[i]}"; done
        read -r -p "请选择学位类型（0 退出）： " choice
        case "$choice" in 0) exit 0 ;; [1-9]) ;; *) echo "编号无效"; exit 1 ;; esac
        degree=${degrees[choice-1]}
        for name in "${names[@]}"; do
            file="$name.docx"
            if [[ -e local/$file || -L local/$file ]]; then
                echo "保留已有文件，请确认学位类型：$file"
            else
                cp -n "templates/$degree/$file" "local/$file"
                echo "已复制 $degree/$file"
            fi
        done
        echo "请填写并保存到 ${local_dir}，关闭文档后再次运行脚本导出。"
        read -r -p "用 Word 打开哪份？1 正式  2 单盲  3 双盲  回车跳过： " edit
        case "$edit" in [1-3]) open -a "Microsoft Word" "local/${names[edit-1]}.docx" ;; esac
        exit 0 ;;
    2) ;;
    *) echo "操作无效"; exit 1 ;;
esac

read -r -p "导出 1 正式  2 单盲  3 双盲  4 全部 [4]  0 退出： " choice
case "$choice" in
    0) exit 0 ;;
    [1-3]) names=("${names[choice-1]}") ;;
    4|'') ;;
    *) echo "编号无效"; exit 1 ;;
esac
failed=0
for name in "${names[@]}"; do
    src="$local_dir/$name.docx"
    dest="$local_dir/$name.pdf"
    if [[ ! -f "$src" || -L "$src" || -L "$dest" || -d "$dest" ]]; then
        echo "跳过，请检查 local/$name.docx 和输出路径。"
        failed=1
        continue
    fi
    if [[ -e "$dest" ]]; then
        read -r -p "替换已有 $name.pdf（可能含签字页）？[y/N] " confirm
        [[ $confirm == [yY] ]] || continue
    fi
    tmp="$local_dir/export-$(uuidgen).pdf"
    if pages=$(export_pdf "$src" "$tmp") && [[ -s "$tmp" && $(head -c 5 "$tmp") == %PDF- ]] &&
        { [[ $name == formal && $pages == 4 ]] || [[ $name != formal && $pages == [12] ]]; }; then
        mv -f "$tmp" "$dest"
        echo "已导出 local/$name.pdf（$pages 页）"
    else
        rm -f "$tmp"
        echo "$name 导出失败，请检查 Word 权限和分页。正式版 4 页，送审版硕士 1 页、博士 2 页。" >&2
        failed=1
    fi
done
echo "请核对输出文件，并在 scutthesis.tex 选择封面。"
exit "$failed"
