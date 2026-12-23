---
name: codex-review
description: Ask Codex to review the work committed so far. Use it at each review point, at the same time as your own reviewers.
---

# Codex review

Watts runs Codex on its server and sends you what it finds. Codex reads your whole change since the branch you started from, with your brief beside it. It sees committed work only.

1. Commit, and make sure the checks pass.
2. Start your own reviewers.
3. Run this with a timeout of 600000 ms (10 minutes):

       bash .claude/skills/codex-review/review.sh

   It pushes your commit to a branch of its own, waits for the answer and prints it. It usually takes 3 to 8 minutes.
4. If it says the review is not there yet, or the command ran out of time, run it again: it goes on waiting for the same review.

An attempt gets 6 reviews at most. The findings are advice: check each against the code, as you do with your other reviewers. When it says there is no review, or the script fails, go on without it and say so in your report.
