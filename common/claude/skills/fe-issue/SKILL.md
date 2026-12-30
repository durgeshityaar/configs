---
name: fe-issue
description: Write a frontend technical issue (high-level plan, API contracts, page hierarchy, composable components, behavior, look, tests) and post it to GitHub. Use whenever the user asks for a FE issue, FE ticket, UI ticket or frontend sub-issue, or wants a screen, page or form planned as a ticket, even if they don't say "technical". For the API or database side use be-issue. Takes precedence over the because plugin's technical-plans skill.
---

# Frontend technical issue

Produce one GitHub issue an engineer can build from without asking a question. The worked example is https://github.com/demtech-ai/BeCause/issues/1578; match its depth and tone.

## 1. Settle the scope

Read the parent issue with its comments and mockups, its sub-issues, and the decisions made in this conversation. When a decision that shapes a page, a component or what the user sees is still open, run the `grilling` skill on it first.

Done when you can list what is in, what is out, and which issues this one depends on.

## 2. Look up the facts

- **API contract:** read the paired BE issue or the real endpoint. Compare every field, limit, status and error code with what the UI needs, and note each gap. The contract belongs to the backend, so a gap is reported in step 6 rather than quietly invented here.
- **Existing UI:** find the pages, shared components, form pattern and text files the work should reuse, with their paths. In because-frontend that means the component library and MUI; in because-support, shadcn/ui.
- **Look:** take colors, font and logo from the real theme file. Calculate the contrast of each color used for text or behind text; normal text needs 4.5:1. Brand colors often fail this, and it is cheaper to catch here than in review.
- **Libraries:** confirm the recommended pattern in the official docs before naming a library.

Done when every path, color, field and library in the draft comes from something you opened.

## 3. Draft

Fill in [TEMPLATE.md](TEMPLATE.md), writing to a file in the job's temp directory. While drafting, answer each of these in the section it belongs to:

- **View states:** what shows while loading, when empty, when loading fails, and on success?
- **Failed requests:** what does the user see for each status and error code, and with no connection?
- **User input:** what happens to typed text after an error, on refresh, and when a choice hides a field?
- **Repeats:** what do a double click and a retry do?
- **Session:** what happens if sign-in expires while the page is open?
- **Accessibility:** where does focus go after each action, and does it work by keyboard and on a small screen?
- **Entry:** how do users reach the page, and what does the link carry?
- **State:** which component owns each piece of state? Prefer local state, and name a library only for a need local state can't meet.

Done when each question has an answer in the draft or clearly does not apply.

## 4. Check the draft

- Every response in the BE contract has a row saying what the user sees.
- Every component in the page hierarchy has a home in the components section, and the reverse.
- Limits and rules point to their shared source; numbers are not repeated.
- Every behavior rule and response row is covered by a test.
- Every "Done when" item can be checked by using or looking at something.
- Everything in it traces to the parent issue, a decision, or a choice you will report in step 6.

## 5. Post

Post when the user asked for the issue to be created; otherwise show the draft and ask.

Match the parent's repo, labels, issue type and title style, and use `[FE] <what it delivers>` when there is no style to match. Then link it as a sub-issue. `sub_issue_id` is the issue's `id`, not its number:

```bash
jq -n --rawfile b fe.md '{title:"[FE] …",body:$b,type:"Task",labels:["task"],assignees:["<login>"]}' > issue.json
gh api repos/<owner>/<repo>/issues --input issue.json > created.json
gh api repos/<owner>/<repo>/issues/<parent>/sub_issues -F sub_issue_id="$(jq .id created.json)"
```

Done when the issue reads back with the right type and assignee, and appears in the parent's sub-issues.

## 6. Report

Give the link, then:
1. A short table of choices the user has not agreed to, each with its reason.
2. Any gap found in the BE contract, with an offer to fix the BE issue.

End with one question or next action.
