#!/usr/bin/env bash
# Usage: ./fetch.sh <day> [-f]
# Downloads the AoC 2026 input for <day> into src/DayDD.txt.
# Creates an empty src/DayDD_test.txt if no sample file exists.
# Session cookie: $AOC_SESSION, or the contents of .aoc-session next to this script.
set -euo pipefail

YEAR=2026
DIR="$(cd "$(dirname "$0")" && pwd)"

day="${1:?usage: $0 <day> [-f]}"
force="${2:-}"
[[ "$day" =~ ^[0-9]+$ ]] && ((10#$day >= 1 && 10#$day <= 25)) || {
    echo "day must be 1-25" >&2; exit 1
}
day=$((10#$day))

session="${AOC_SESSION:-}"
if [[ -z "$session" && -f "$DIR/.aoc-session" ]]; then
    session="$(tr -d '[:space:]' <"$DIR/.aoc-session")"
fi
[[ -n "$session" ]] || {
    echo "set AOC_SESSION or put your session cookie in $DIR/.aoc-session" >&2; exit 1
}

name="$(printf 'Day%02d' "$day")"
out="$DIR/src/$name.txt"
sample="$DIR/src/${name}_test.txt"
if [[ ! -e "$sample" ]]; then
    touch "$sample"
fi

if [[ -s "$out" && "$force" != "-f" ]]; then
    echo "$out already exists (use -f to overwrite)" >&2; exit 1
fi

tmp="$(mktemp)"
trap 'rm -f "$tmp"' EXIT
status=$(curl -sS -o "$tmp" -w '%{http_code}' \
    -A "${AOC_USER_AGENT:-aoc-input-fetcher (personal script)}" \
    -b "session=$session" \
    "https://adventofcode.com/$YEAR/day/$day/input")

if [[ "$status" != 200 ]]; then
    echo "HTTP $status: $(head -c 200 "$tmp")" >&2; exit 1
fi
mv "$tmp" "$out"
echo "wrote $out ($(wc -l <"$out" | tr -d ' ') lines)"
