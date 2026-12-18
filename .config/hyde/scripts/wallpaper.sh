#!/usr/bin/env bash
# User override (HyDE searches ~/.config/hyde/scripts first).
# Only the interactive picker (-S / --select, e.g. Super+Shift+W runs "wallpaper -GS")
# is sent to the slanted-card picker; every other call goes to HyDE's original script.
LIB="${LIB_DIR:-$HOME/.local/lib}/hyde/wallpaper.sh"
orig=("$@")
parsed=$(getopt --options GSjnprb:s:t:go:h \
    --longoptions "link,global,select,multi-select,json,next,previous,random,set:,start,backend:,get,output:,help,filetypes:,cache:" \
    --name wallpaper -- "$@" 2>/dev/null) || exec "$LIB" "$@"
eval set -- "$parsed"
select=false other=false
while [ "$1" != "--" ]; do
    case "$1" in
    -S | --select) select=true ;;
    -G | --global) ;;
    *) other=true ;;
    esac
    shift
done
if $select && ! $other && command -v style-picker >/dev/null; then
    exec style-picker wallpaper
fi
exec "$LIB" "${orig[@]}"
