#!/usr/bin/env bash
# Asks Watts for a Codex review of the last commit and prints it. One call takes less than 10 minutes, git included, as
# long as a command may run: run it again to go on waiting for the same review. 25 minutes after it asked, it gives up.
set -euo pipefail
id=$(cat "$(dirname "$0")/attempt")
state=$(git rev-parse --absolute-git-dir)/codex-review
n=0 at=0 head= # the last review asked for, when (0: nobody waits for it now), and the commit it is of
if [ -f "$state" ]; then read -r n at head < "$state"; fi
# Given up on, and the work went on since: ask anew.
if [ $(($(date +%s) - at)) -ge 1500 ] && [ "$head" != "$(git rev-parse HEAD)" ]; then at=0; fi
bounded() { if command -v timeout > /dev/null; then timeout 60 "$@"; else "$@"; fi; }

if [ "$at" = 0 ]; then
  if [ "$n" -ge 6 ]; then
    echo "No review: 6 is the most for one attempt. Go on with your other reviewers."
    exit 0
  fi
  left=$(git status --porcelain)
  if [ -n "$left" ]; then printf 'Not committed, so not in the review:\n%s\n' "$left"; fi
  n=$((n + 1)) head=$(git rev-parse HEAD)
  # A commit of its own, so that no CI runs for it.
  commit=$(git commit-tree "HEAD^{tree}" -p HEAD -m "Watts: review a/$id-$n [skip ci]")
  echo "$n 0" > "$state" # before the push: if it fails, the next call asks anew, under the next number
  bounded git push -q --no-verify origin "$commit:refs/heads/a/$id-$n"
  at=$(date +%s)
  echo "$n $at $head" > "$state"
fi
echo "Review a/$id-$n is of commit ${head:0:7}."

until=$(($(date +%s) + ${WATTS_WAIT:-440}))
while :; do
  if bounded git fetch -q origin "+refs/heads/p/$id-$n:refs/codex-review" 2>/dev/null; then
    git show refs/codex-review:review.md
    echo "$n 0" > "$state"
    exit 0
  fi
  now=$(date +%s)
  if [ $((now - at)) -ge 1500 ]; then
    echo "$n 0" > "$state"
    echo "No review after 25 minutes. Go on with your other reviewers, and say so in your report."
    exit 0
  fi
  if [ "$now" -ge "$until" ]; then
    echo "Not there yet. Run this again to go on waiting."
    exit 0
  fi
  sleep "${WATTS_POLL:-20}"
done
