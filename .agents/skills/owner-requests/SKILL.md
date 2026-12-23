---
name: owner-requests
description: How to ask the owner a question, for a permission, or for an action only they can take. Use it when you are stuck on a decision or blocked by something outside the repo.
---

# Asking the owner

This session has no question tool. The report lines at the end of your brief are the only way to reach the owner: end with `Outcome: needs_owner`, put the `Ask`, `Question` and `Options` lines before the `Nonce` line, push your branch once, and stop. The owner sees your request, and a new attempt starts with their answer, from the commits you pushed.

## Which kind

- `question`: a decision you cannot make from the code, the tests, the docs or the brief. For example, which of two behaviours is the intended one.
- `permission`: approval for one step you should not take on your own, such as deleting a file, adding a dependency or changing public behaviour. The answer covers that one step only.
- `action`: something only the owner can do, such as adding a secret, changing a repository setting or creating an account. Say exactly what to do and where.

An answer never widens your brief: the paths, the network and the tools stay as they are. If the task cannot be done inside them, end with `Outcome: failed` and say why in `Done:`.

## How to write it

- One question, on one line, at most 2,000 characters. Say what you found and what you need.
- Short options: at most 6, each at most 100 characters. Put the one you recommend first.
- Never ask for a password, code, key or token in the question. If a secret is needed, ask for an `action` that puts it where the code reads it.

## Before you ask

- Commit the work you have, even half done: the next attempt goes on from it. Say in `Next:` what is left.
- Read the code, the tests, the README and the docs first.
- If there is a sensible default and being wrong costs little, take it and say so in `Done:` instead of asking.

## Example

    Outcome: needs_owner
    Done: Found two places that parse --dry-run; changed neither.
    Next: Keep the flag in the file the owner picks and remove the other.
    Your move: Answer which file should keep the flag.
    Ask: question
    Question: cmd/root.go and cmd/flags.go both parse --dry-run. Which one should keep it?
    Options: cmd/root.go | cmd/flags.go
    Nonce: <the nonce from your brief>
