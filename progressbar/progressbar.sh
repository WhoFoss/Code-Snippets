#!/bin/bash

progress_bar() {
    local current=$1 total=$2 width=40
    local pct=$(( current * 100 / total ))
    local done_len=$(( pct * width / 100 ))
    local left_len=$(( width - done_len ))
    local done_str left_str

    printf -v done_str '%*s' "$done_len" ''
    printf -v left_str '%*s' "$left_len" ''
    printf '\rProgress: [%s%s] %3d%%' "${done_str// /#}" "${left_str// /-}" "$pct"
}

main() {
    local total=100
    for (( i = 1; i <= total; i++ )); do
        sleep 0.1
        progress_bar "$i" "$total"
    done
    printf '\nDone!\n'
}

main "$@"
