#!/bin/sh
# Claude Code status line (POSIX sh, needs jq).
# Shows: dir [· branch] | ctx: used/total | 5h: X% 7d: Y%

input=$(cat)

eval "$(printf '%s' "$input" | jq -r '
  @sh "dir=\(.workspace.current_dir // "")",
  @sh "tok=\((.context_window.current_usage.input_tokens // 0)
            + (.context_window.current_usage.cache_read_input_tokens // 0)
            + (.context_window.current_usage.cache_creation_input_tokens // 0))",
  @sh "ctx_size=\(.context_window.context_window_size // "")",
  @sh "five_hr=\(.rate_limits.five_hour.used_percentage // "" | if . == "" then . else floor end)",
  @sh "seven_day=\(.rate_limits.seven_day.used_percentage // "" | if . == "" then . else floor end)"
')"

case "$dir" in
  "$HOME"*) short_dir="~${dir#"$HOME"}" ;;
  *) short_dir="$dir" ;;
esac

branch=""
[ -d "$dir" ] && branch=$(git -C "$dir" -c core.useBuiltinFSMonitor=false -c gc.auto=0 \
  rev-parse --abbrev-ref HEAD 2>/dev/null)

out="$short_dir"
[ -n "$branch" ] && out="$out · $branch"
[ -n "$ctx_size" ] && out="$out | ctx: $((tok / 1000))k/$((ctx_size / 1000))k"
[ -n "$five_hr" ] && [ -n "$seven_day" ] && out="$out | 5h: ${five_hr}% 7d: ${seven_day}%"

printf '%s' "$out"
