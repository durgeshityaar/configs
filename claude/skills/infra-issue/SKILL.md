---
name: infra-issue
description: Write an infrastructure technical issue (what changes in which repo, resources, secrets and settings, rollout order, checks, rollback) and post it to GitHub. Use whenever the user asks for an infra issue, infra ticket, DevOps ticket or infra sub-issue, or wants Terraform, Helm, Cloudflare, GCP, AWS, secrets or environment settings planned as a ticket. For API or database work use be-issue; for UI work use fe-issue. Takes precedence over the because plugin's technical-plans skill.
---

# Infrastructure technical issue

Produce one GitHub issue an engineer can carry out without asking a question or breaking a live environment.

## 1. Settle the scope

Read the parent issue with its comments, its sub-issues, and the decisions made in this conversation. When a decision that shapes a resource, an environment or who has access is still open, run the `grilling` skill on it first.

Done when you can list what is in, what is out, which environments are covered, and which issues need this one.

## 2. Look up the facts

Read from `origin/main`, because local checkouts are often behind.

- **Environments:** list every deployment from the config itself, then say which are covered and why any are left out. Check whether one is being retired; recent commits show it.
- **Pattern:** find the latest similar change and copy its files, naming and order.
- **Reach of each value:** trace every secret and setting from its source to the pods or Workers that load it. A shared bundle can hand a secret to something that should not have it.
- **What is automatic:** read the workflows to learn what a merge really does, and which steps a person must run.
- **Provider limits:** confirm in the official docs anything that can't be changed later, forces a replacement, or fails when empty.

Done when every file, resource and environment in the draft comes from something you opened.

## 3. Draft

Fill in [TEMPLATE.md](TEMPLATE.md), writing to a file in the job's temp directory. While drafting, answer each of these in the section it belongs to:

- **Order:** what must exist before what, and what breaks if two steps are swapped?
- **Half done:** is every environment safe if work stops after any step?
- **Access:** who and what can read each secret, and is that the smallest set?
- **Permanent choices:** what can't be changed after creation, such as region?
- **Secret values:** how is the value created and stored without appearing in git, Terraform state, logs or shell history?
- **Rotation:** how is it changed later without an outage?
- **Destroy and rollback:** does the plan destroy anything, and how is each step undone?
- **People:** which steps need an admin or cluster access?

Done when each question has an answer in the draft or clearly does not apply.

## 4. Check the draft

- Every setting the app issues name is created here, with the same name, and the reverse.
- Every covered environment appears in the environment table.
- Every step that can break something live has a check right after it.
- No secret value, or command that prints one, appears in the issue.
- Everything in it traces to the parent issue, a decision, or a choice you will report in step 6.

## 5. Post

Post when the user asked for the issue to be created; otherwise show the draft and ask.

Match the parent's repo, labels, issue type and title style, and use `[Infra] <what it delivers>` when there is no style to match. Then link it as a sub-issue. `sub_issue_id` is the issue's `id`, not its number:

```bash
jq -n --rawfile b infra.md '{title:"[Infra] …",body:$b,type:"Task",labels:["task"],assignees:["<login>"]}' > issue.json
gh api repos/<owner>/<repo>/issues --input issue.json > created.json
gh api repos/<owner>/<repo>/issues/<parent>/sub_issues -F sub_issue_id="$(jq .id created.json)"
```

Done when the issue reads back with the right type and assignee, and appears in the parent's sub-issues.

## 6. Report

Give the link, then a short table of choices the user has not agreed to, each with its reason, and the steps that need someone else. End with one question or next action.
