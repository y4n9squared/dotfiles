#!/bin/sh
input=$(cat)
dir="${XDG_CACHE_HOME:-$HOME/.cache}/claude-statusline"
mkdir -p "$dir"
eval "$(printf %s "$input" | jq -r '@sh "sid=\(.session_id) pid=\(.prompt_id // "-") total=\(.cost.total_cost_usd // 0) cwd=\(.workspace.current_dir // .cwd // "")"')"
state="$dir/$sid"
last_pid=$pid base=$total last_total=$total
[ -f "$state" ] && read -r last_pid base last_total < "$state"
[ "$pid" != "$last_pid" ] && base=$last_total
printf '%s %s %s\n' "$pid" "$base" "$total" > "$state.$$" && mv -f "$state.$$" "$state"
CLAUDE_TURN_COST=$(awk -v t="$total" -v b="$base" 'BEGIN { printf "%.2f", t - b }')
export CLAUDE_TURN_COST
month=$(jq -r '
  .cachedUsageUtilization as $c
  | $c.utilization.spend.used as $u
  | select($u.amount_minor != null)
  | ($u.amount_minor / pow(10; $u.exponent // 2) | floor | tostring
      | [scan("\\d{1,3}(?=(?:\\d{3})*$)")] | join(",")) as $amount
  | ((now - ($c.fetchedAtMs // 0) / 1000) / 3600 | floor) as $age
  | "\($amount)/mo" + (if $age >= 1 then " \($age)h" else "" end)
' "$HOME/.claude.json" 2>/dev/null)
[ -n "$month" ] && export CLAUDE_MONTH_SPEND="$month"
[ -n "$cwd" ] && cd "$cwd" 2>/dev/null
{ read -r gitdir; read -r common; read -r prefix; read -r branch; } <<EOF
$(git rev-parse --path-format=absolute --git-dir --git-common-dir --show-prefix --abbrev-ref HEAD 2>/dev/null)
EOF
[ -n "$branch" ] && export CLAUDE_BRANCH="$branch"
target=$PWD
if [ -n "$common" ] && [ "$gitdir" != "$common" ]; then
  main=${common%/.git}
  target=$main/$prefix
  [ -d "$target" ] || target=$main
fi
home=$(cd "$HOME" 2>/dev/null && pwd -P)
case $target in "$home"/*) target=$HOME${target#"$home"} ;; esac
cd "$target" 2>/dev/null
printf %s "$input" | starship statusline claude-code
