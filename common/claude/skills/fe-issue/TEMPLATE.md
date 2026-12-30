# Issue template

Everything below the line is the issue body. Text in `<…>` is guidance to replace.

Writing rules:
- Plain words, short sentences, result first. Tables for data, numbered lists for order, checkboxes for work.
- Identifiers in backticks, code in tagged fences, other issues as full URLs.
- Quote the exact text users will read when the wording matters.
- Describe components by what they take and do. Leave out JSX and CSS.
- Keep the section order. Drop a numbered section that does not apply, then renumber.
- Say each thing once, in the section that owns it.

---

## What needs to be done
<One or two sentences: what gets built and what the user can do with it.>

**1. High-level plan**

<Mermaid `flowchart TD` of what the user goes through, including failures. Under about 12 boxes.>

Build order:
1. <Up to five steps, each leaving something that runs. Start with what mocked responses allow.>

**2. API contracts**

<Full URL of the BE issue that defines them.>

| Endpoint | Used for |
|---|---|

<What the UI sends, only where it needs a rule the BE issue doesn't state:>

| Field | Rule |
|---|---|

<Query parameters the page accepts, with an example URL, when other pages link to it.>

| Response | What the user sees |
|---|---|
| <each status, then unknown errors, then no connection> | |

**3. Page hierarchy**

```text
<Layout>
├── <route>   <Page>
│   ├── <view state>     <component>
│   └── <view state>
│       └── <component>  <when it shows>
└── *         <not found>
```

**4. Composable components**

| Layer | Path | Holds |
|---|---|---|
| <base, shared, feature, pages, data, text> | `<path>` | <mark 🆕 for new, 🔄 for changed when the repo already exists> |

| Component | Takes | Does |
|---|---|---|
| `<Component>` | <props> | <one line, including any state it owns> |

- [ ] <Library and state rules>

**5. Behavior**
- [ ] <Rules a user would notice: when errors appear, what clears, what stays, what is disabled>

**6. Look and accessibility**

| Token | Value |
|---|---|
| <only when the work sets up or changes a theme; otherwise name the existing theme> | |

- [ ] <Contrast, labels, linked errors, focus after each action, keyboard, smallest width>

**7. Tests**

| Level | Tool | Covers |
|---|---|---|
| <unit, component, mocked API, accessibility, end to end> | <the repo's tools> | <specific scenarios> |

## Why
<One sentence: who needs this.>

## Done when
- [ ] <Outcomes someone can check, not a repeat of the tasks>

## Additional context
- Depends on <full URLs and what is needed from each>
- Not included: <what a reader might expect to find here>
- <Mockup link>
