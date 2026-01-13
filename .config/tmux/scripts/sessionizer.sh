#!/usr/bin/env bash
set -euo pipefail

if ! command -v fzf >/dev/null 2>&1; then
  echo "sessionizer: fzf not found. Install fzf and try again." >&2
  exit 1
fi

if [[ -n "${TMUX_SESSIONIZER_DIRS:-}" ]]; then
  IFS=":" read -r -a roots <<< "${TMUX_SESSIONIZER_DIRS}"
else
  roots=(
    "$HOME/projects"
  )
fi

dirs=()
for root in "${roots[@]}"; do
  [[ -d "$root" ]] || continue
  while IFS= read -r -d '' dir; do
    dirs+=("$dir")
  done < <(find "$root" -mindepth 1 -maxdepth 2 -type d -print0)
done

if [[ ${#dirs[@]} -eq 0 ]]; then
  echo "sessionizer: no project directories found." >&2
  exit 1
fi

selected=$(printf '%s\n' "${dirs[@]}" | sort -u | fzf --prompt="Project> ")
[[ -n "${selected}" ]] || exit 0

session_name=$(basename "$selected" | tr '. ' '__')

if tmux has-session -t "$session_name" 2>/dev/null; then
  tmux switch-client -t "$session_name"
  exit 0
fi

if [[ -n "${TMUX:-}" ]]; then
  tmux new-session -ds "$session_name" -c "$selected"
  tmux switch-client -t "$session_name"
else
  tmux new-session -s "$session_name" -c "$selected"
fi
