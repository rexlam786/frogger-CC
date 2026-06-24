#!/bin/sh
printf '\033c\033]0;%s\a' frogger-CC
base_path="$(dirname "$(realpath "$0")")"
"$base_path/frogger-CC.x86_64" "$@"
