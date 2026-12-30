---
name: be-issue
description: Write a backend technical issue (flow, states, tables, API, layer logic, tests) and post it to GitHub. Use when the user asks for a BE issue, BE ticket or backend sub-issue. Takes precedence over the because plugin's technical-plans skill.
---

# Backend technical issue

Produce one GitHub issue an engineer can build from without asking a question. The worked example is https://github.com/demtech-ai/BeCause/issues/1577; match its depth and tone.

## 1. Settle the scope

Read the parent issue with its comments, its sub-issues, and the decisions made in this conversation. When a decision that shapes a table, an endpoint or a state is still open, run the `grilling` skill on it first.

Done when you can list what is in, what is out, and which issue this one depends on.

## 2. Look up the facts

- **Code:** open the module the work touches and take real paths, names, layers and the test setup from it. For a new repo, use the setup issue and the closest existing repo.
- **Platform:** confirm in the official docs each database or platform behavior the design relies on, such as transactions, unique keys, limits and foreign keys.

Done when every path, column and platform claim in the draft comes from something you opened, or is marked 🆕.

## 3. Draft

Fill in [TEMPLATE.md](TEMPLATE.md), writing to a file in the job's temp directory. While drafting, answer each of these in the section it belongs to:

- **Repeats:** what does the same request sent twice do?
- **Races:** what happens when two people change the same row at once?
- **Partial failure:** which writes save together, and what is left if one fails?
- **Trust:** which values come from the session and are ignored in the body?
- **Errors:** what status and code does each failure return?
- **Privacy:** what is logged, and what must stay out of logs?
- **Existing data:** for a changed table, what happens to rows already there?

Done when each question has an answer in the draft or clearly does not apply.

## 4. Check the draft

- Every table column is written by some logic step or named as belonging to a later issue.
- Every error code has a trigger and a test.
- Every state change in the diagram is allowed by the logic and covered by a test.
- Every "Done when" item can be checked by running or looking at something.
- Everything in it traces to the parent issue, a decision, or a choice you will report in step 6.

## 5. Post

Post when the user asked for the issue to be created; otherwise show the draft and ask.

Match the parent's repo, labels, issue type and title style, and use `[BE] <what it delivers>` when there is no style to match. Then link it as a sub-issue. `sub_issue_id` is the issue's `id`, not its number:

```bash
jq -n --rawfile b be.md '{title:"[BE] …",body:$b,type:"Task",labels:["task"],assignees:["<login>"]}' > issue.json
gh api repos/<owner>/<repo>/issues --input issue.json > created.json
gh api repos/<owner>/<repo>/issues/<parent>/sub_issues -F sub_issue_id="$(jq .id created.json)"
```

Done when the issue reads back with the right type and assignee, and appears in the parent's sub-issues.

## 6. Report

Give the link, then a short table of the choices you made that the user has not agreed to, each with its reason. End with one question or next action.
