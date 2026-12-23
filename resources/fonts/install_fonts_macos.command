#!/bin/bash
# Finder entry point for macOS.
if [[ -t 0 && $# == 0 ]]; then
    trap 'read -r -p "按回车关闭窗口…" _ || true' EXIT
fi
/bin/bash "$(dirname "$0")/install_fonts_macos_linux.sh" "$@"
