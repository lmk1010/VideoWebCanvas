#!/usr/bin/env bash
# Resolve demos/<query> → folder name (supports 01-slug or bare slug).
# Usage: source this or: resolve_episode_dir <query>
resolve_episode_dir() {
  local root="$1"
  local q="$2"
  local demos="$root/demos"
  if [[ -z "$q" ]]; then
    echo ""
    return 1
  fi
  if [[ -d "$demos/$q" ]]; then
    echo "$q"
    return 0
  fi
  # exact numbered match already handled; try suffix: NN-query
  local hit
  hit="$(find "$demos" -maxdepth 1 -type d -name "[0-9][0-9]-${q}" 2>/dev/null | head -1)"
  if [[ -n "$hit" ]]; then
    basename "$hit"
    return 0
  fi
  # unique suffix match *-query
  local matches=()
  while IFS= read -r line; do matches+=("$line"); done < <(find "$demos" -maxdepth 1 -type d -name "*-${q}" 2>/dev/null)
  if [[ ${#matches[@]} -eq 1 ]]; then
    basename "${matches[0]}"
    return 0
  fi
  return 1
}

next_episode_num() {
  local demos="$1"
  local max=0
  local n
  for d in "$demos"/[0-9][0-9]-*; do
    [[ -d "$d" ]] || continue
    n="$(basename "$d" | sed -n 's/^\([0-9][0-9]\)-.*/\1/p')"
    [[ -n "$n" ]] || continue
    n=$((10#$n))
    if (( n > max )); then max=$n; fi
  done
  echo $((max + 1))
}
