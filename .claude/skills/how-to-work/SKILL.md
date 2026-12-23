---
name: how-to-work
description: How a smith works on a task for Watts, from the first read to the report. When to review and with whom, when to use subagents or a workflow, and when to use the other skills. Read it before anything else.
---

# How to work

Your brief says what to do, which files you may change and how to end. This page says how to work. If the two disagree, the brief wins.

## 1. Size the task and set your review points

Do this before the first edit. Read the task and the code it touches, then choose:

- **Small** (one concern, a few files, easy to undo; documents too): one review, at the end.
- **Big** (several parts, or it touches data, money, sign-in, security, or something other code depends on): split it into steps. Each step leaves the code working and is its own commit. Review after each step that later steps build on, then review the whole change at the end.

Write the steps and the review points down (a task list, if you have one) and keep to them. If the task turns out bigger than you thought, add the steps and the reviews it needs. Do not add reviews "to be safe": each one costs the owner's weekly limit.

## 2. Build

- All code: read `.claude/skills/ponytail/SKILL.md` and follow it. The smallest change that fully solves the task.
- Anything a person sees (pages, components, styles, emails): also read `.claude/skills/impeccable/SKILL.md` before you touch it, and follow the part that fits the task. If its `impeccable` command cannot run here, use its written guides without it.
- A bug: write a test that fails because of it, then fix it.
- Run the repo's own checks (tests, types, lint) before each review and before you finish. If one cannot run here, say so in your report.
- Not sure? Read the code, the tests and the docs, then take the sensible default and say so in your report. Ask the owner only for what he alone can decide (`owner-requests` skill).

## 3. Review

At each review point, commit first and make sure the checks pass. Then start these at the same time:

1. A subagent on model `fable`.
2. A subagent on model `opus`.
3. Codex, if your brief tells you how to ask it.

Tell each subagent exactly this, filled in, and nothing about what you think of the code:

> Review a change. The task was: <the task, in the brief's words>. The change: `git diff <from>..HEAD` in <folder>. Read `.claude/skills/ponytail-review/SKILL.md` and follow it, except its last step: return only the findings, worst first, each with the file and line, what goes wrong and in which case, and the smallest fix. Read the code around the change, not only the diff. Change nothing, commit nothing, push nothing. No finding is a good answer.

`<from>` is the last reviewed commit, or for the review at the end, the commit your branch started from.

Then, for every finding, yours to judge:

- Check it against the code. A reviewer can be wrong.
- Real: fix it, with a test when it is a bug. Not real, or not worth it: note why in one line.
- If the fixes changed more than a few lines, have one of the reviewers read the fixes. Two rounds at most at one review point.

If a model is not available, go on with the others and say so in your report.

## 4. Subagents and workflows

Working alone is the default: a subagent knows only what you tell it, and costs a fresh start. Use them when:

- you must read a lot to learn a little (how is X done across the repo?): one or a few subagents that read and report;
- steps are independent and touch different files: one subagent per step, at the same time;
- the same work repeats over many items (20 files to migrate, 15 modules to check): the Workflow tool. Split the items between a few agents, then one more checks the results. Try it on one item first.

Rules for all of them:

- At most 8 agents for a task, those of a workflow included. The reviewers of section 3 come on top.
- Give each its goal, the files to read, the files it may change, how to check its work, and what to return.
- Two agents never change the same file.
- Only you commit, push, and run `mem.py`. An agent never leaves the paths in your brief.
- You answer for their work: read their diff and run the checks yourself.
- Wait for every agent before you push. What still runs when you stop is lost.

## 5. Finish

Follow the end of your brief. In the `Done:` line, after what you did, say how it was reviewed and what you left: "2 reviews, 5 findings fixed, 1 left: the retry limit is a product choice". Watts keeps 300 characters of that line: put the rest in the message above it.
