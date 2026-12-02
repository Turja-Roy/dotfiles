#!/bin/bash

# Waybar Todoist module. Bar: icon + count of overdue/today. Tooltip: overdue + next 10.
# Token: ~/.config/todoist/token (chmod 600), NOT in the dotfiles repo.
#   https://app.todoist.com/app/settings/integrations -> Developer -> API token

TOKEN_FILE="${TODOIST_TOKEN_FILE:-$HOME/.config/todoist/token}"
CACHE="/tmp/waybar_todoist_cache.json"
API="https://api.todoist.com/api/v1/tasks"
SIGNAL=9

err() { printf '{"text":"󰄲 ?","tooltip":"%s","class":"error"}\n' "$1"; exit 0; }

if [[ "$1" == "refresh" ]]; then
    pkill -RTMIN+$SIGNAL waybar
    exit 0
fi

[[ -r "$TOKEN_FILE" ]] || err "todoist: no token at $TOKEN_FILE"
TOKEN=$(<"$TOKEN_FILE")
TOKEN="${TOKEN//[$'\t\r\n ']/}"
[[ -n "$TOKEN" ]] || err "todoist: token file is empty"

if raw=$(curl -sf --max-time 10 -H "Authorization: Bearer $TOKEN" "$API"); then
    printf '%s' "$raw" > "$CACHE"
elif [[ -r "$CACHE" ]]; then
    raw=$(<"$CACHE")   # offline: render stale data rather than blanking the module
else
    err "todoist: fetch failed, no cached data"
fi

# Local UTC offset in seconds; the API mixes UTC ("...Z"), floating-local and date-only.
off=$(date +%z)
tz=$(( ${off:0:1}1 * (10#${off:1:2} * 3600 + 10#${off:3:2} * 60) ))

out=$(printf '%s' "$raw" | jq -c --argjson tz "$tz" --argjson now "$(date +%s)" '
  def epoch($s):
    ($s | sub("\\.[0-9]+"; "")) as $t
    | if ($t | test("Z$")) then ($t | fromdateiso8601)
      elif ($t | length) <= 10 then (($t + "T00:00:00Z") | fromdateiso8601) - $tz
      else (($t + "Z") | fromdateiso8601) - $tz
      end;
  def local($e): (($e + $tz) | todate);
  def day($e): local($e)[0:10];

  day($now) as $today
  | day($now + 86400) as $tomorrow
  | [ (if type == "array" then . else .results end)[]
      | select(.due != null)
      | (.due.datetime // .due.date) as $s
      | (try epoch($s) catch null) as $e
      | select($e != null)
      | { e: $e,
          allday: (($s | sub("\\.[0-9]+"; "") | length) <= 10),
          content: (.content | @html) } ]
    | map(. + { d: day(.e) })
    | map(. + { overdue: (if .allday then .d < $today else .e < $now end) })
    | sort_by(.e)
  | (map(select(.overdue))) as $late
  | (map(select(.overdue | not))) as $next
  | ($late | length) as $n_late
  | ($next | map(select(.d == $today)) | length) as $n_today

  | def duelabel:
      (if .allday then "" else " " + local(.e)[11:16] end) as $time
      | if .d == $today then (if .allday then "Today" else local(.e)[11:16] end)
        elif .d == $tomorrow then "Tomorrow" + $time
        else ((.e + $tz) | strftime("%a %d %b")) + $time
        end;
  def line: "  <span alpha=\"55%\">" + duelabel + "</span>   " + .content;

  { text: "󰄲 \($n_late + $n_today)",
    class: (if $n_late > 0 then "overdue" elif $n_today > 0 then "today" else "clear" end),
    tooltip: (
      (if $n_late > 0 then ["<b>Overdue (\($n_late))</b>"] + ($late | map(line)) + [""] else [] end)
      + (if ($next | length) > 0 then ["<b>Upcoming</b>"] + ($next[0:10] | map(line))
         else ["No upcoming tasks"] end)
      | join("\n")) }
') || err "todoist: could not parse API response"
[[ -n "$out" ]] || err "todoist: empty response"
echo "$out"
