# Issue template

Everything below the line is the issue body. Text in `<…>` is guidance to replace.

Writing rules:
- Plain words, short sentences, result first. Tables for data, numbered lists for order, checkboxes for work.
- Identifiers in backticks, code and JSON in tagged fences, other issues as full URLs.
- Describe logic in words. Leave out function bodies and migration SQL.
- Keep the section order and numbering. Drop a numbered section that does not apply, then renumber.
- Say each thing once, in the section that owns it.

---

## What needs to be done
<One or two sentences: what gets built and what a successful request returns.>

**1. High-level flow**

<Mermaid `flowchart TD`, from the request to each possible response. One diagram per endpoint that has branches. Under about 10 boxes.>

**2. States**

<Only when a row has a lifecycle. One Mermaid `stateDiagram-v2` per state column, then bullets for rules the diagram can't show, such as skipping forward or who can move it. Label moves that a later issue adds.>

**3. Database tables**

`<table>` <mark 🆕 for new, 🔄 for changed; for a changed table list only the changed columns>

| Column | Type | Notes |
|---|---|---|
| `<column>` | <type, nullable, unique, foreign key> | <allowed values, who sets it, default> |

- [ ] <Checks, indexes, migration, and what happens to existing rows>

**4. API**

| Endpoint | Purpose | Returns |
|---|---|---|
| `<METHOD /path>` | <what it does and who may call it> | <success statuses> |

<A JSON example for each request and response, with made-up data.>

<The error shape as JSON, then:>

| Status | Code | When |
|---|---|---|

| Field | Rule |
|---|---|
| `<field>` | <required or optional, limits> |

**5. Logic at each layer**

| Layer | Path | Does |
|---|---|---|
| <the repo's real layers, outermost first> | `<path>` | <one line> |

`<serviceFunction>`
1. <Steps in order. Say which writes share a transaction and what happens on conflict.>

<Config, jobs, permissions and logging as checkboxes, when they apply.>

**6. Tests**

| Level | Covers |
|---|---|
| <unit, API, service, safety> | <specific scenarios, including repeats, races and each error code> |

**Build order**
1. <Up to five steps, each one leaving the tests passing.>

## Why
<One sentence: who or what needs this.>

## Done when
- [ ] <Outcomes someone can check, not a repeat of the tasks>

## Additional context
- Depends on <full URL and what is needed from it>
- Not included: <what a reader might expect to find here>
