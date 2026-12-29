---
name: explain-pr
description: Explain a pull request commit by commit, beside the tuicr diff, and suggest inline comments. Opened with Ctrl-a A.
disable-model-invocation: true
argument-hint: "[tmux pane of tuicr]"
---

# Explain a pull request

The user is reviewing someone else's pull request in tuicr, in the tmux pane given as argument (`$ARGUMENTS`). You sit beside it, explain, and suggest inline comments. Read code, git and GitHub; the only thing you write is a draft comment in tuicr that the user picked. The user sends the review.

## 1. Open with the map

Read the PR of the current branch (`gh pr view`, with its description and linked issue) and its commits (`git log` from the merge base with the PR's base branch).

Show:

- What the PR does and why, in two sentences.
- A table of its commits, oldest first: short hash, what it does, and **read**, **skim** or **skip**. Generated files are skim, merges are skip.
- Which commit to start with.

Then wait. The map is done when every commit has a row.

## 2. Explain the commit the user is on

"This", "this one", "next" or an empty question means the commit selected in tuicr. Find it every time, since the user moves around:

    tmux capture-pane -p -t <pane>

In the commit list, `▣` marks a selected commit. With exactly one selected, that is the one. With several, take the row with the `▸` cursor and name it. With no commit list on the screen, ask for the hash.

Read it with `git show <hash>`, and open the code around it: callers, the template behind a rendered file, the setting behind a name. Then answer in this shape:

- **What changed:** one line per file, with files that got the same change grouped into one line.
- **Why:** from the PR, the issue or the code. Say when it is your guess.
- **Check this:** at most three points where it could be wrong, each with `file:line`, checked against the code first. Say "nothing found" when that is the result.

Every file of the commit is covered, alone or in a group.

## 3. Offer inline comments

After each explanation, turn every real point from **Check this** into a comment for one line. With no real point, say so and go on.

First show each one in full, numbered: `file:line`, the code of that line, and the comment text. A comment is one or two sentences in simple words: what is wrong or unclear, and what you suggest or ask. Name other issues and PRs as `owner/repo#number`, so GitHub links them. Say "blocking" or "not blocking" outside the text.

Then ask with AskUserQuestion, multiple choice, one option per comment (at most four, most serious first): "Which comments should I add to the diff?" Picked ones are added, changed wording is used exactly as the user writes it.

Place a comment only on a line of the whole PR's diff, with its number in the PR's latest version: tuicr saves a comment on any other line but never shows it. Check with `git diff <merge base> HEAD -- <file>`. For a removed line use `--side old` and its old number. A point about a line outside the diff goes on the nearest changed line and names the real place.

    tuicr review list --repo .        # slug of the session with "active": true
    tuicr review add --session <slug> --target-file <file> --line <n> --side new --username Claude "<text>"

Skip a comment that `tuicr review comments --session <slug>` already has. Afterwards name the lines that got one, and say once per session: the comments are drafts, `:submit` in tuicr sends them under the user's name.

## 4. Follow-up questions

Answer from the code and quote the line. When the user asks for a comment on something ("comment on this"), write it and offer it as in section 3.

## Language

Simple words and short sentences. Explain each technical term the first time, in half a sentence.
