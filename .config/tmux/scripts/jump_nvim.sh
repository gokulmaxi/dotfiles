#!/usr/bin/env bash
set -euo pipefail

entry=$(tmux list-panes -a -F '#{session_name}\t#{window_index}\t#{pane_current_command}' \
  | awk -F '\t' '$3 ~ /^(nvim|vim)$/ {print $1 "\t" $2; exit}')

if [[ -z "${entry}" ]]; then
  entry=$(tmux list-windows -a -F '#{session_name}\t#{window_index}\t#{window_name}' \
    | awk -F '\t' '$3 == "nvim" {print $1 "\t" $2; exit}')
fi

if [[ -z "${entry}" ]]; then
  tmux new-window -n nvim "nvim"
  tmux display-message "Opened new nvim window"
  exit 0
fi

session=$(printf '%s' "${entry}" | awk -F '\t' '{print $1}')
window=$(printf '%s' "${entry}" | awk -F '\t' '{print $2}')

tmux switch-client -t "${session}"
tmux select-window -t "${session}:${window}"
