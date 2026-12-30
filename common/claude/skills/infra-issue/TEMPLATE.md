# Issue template

Everything below the line is the issue body. Text in `<…>` is guidance to replace.

Writing rules:
- Plain words, short sentences, result first. Tables for data, numbered lists for order, checkboxes for work.
- Identifiers in backticks, commands in tagged fences, other issues as full URLs.
- Describe resources by name and key settings. Leave out full Terraform or YAML.
- Keep the section order. Drop a numbered section that does not apply, then renumber.
- Say each thing once, in the section that owns it.

---

## What needs to be done
<One or two sentences: what gets created and what it makes possible.>

**1. High-level plan**

<Mermaid `flowchart LR` of how the pieces connect, from source to what uses them. Under about 10 boxes.>

**2. Environments**

| Environment | <what differs: namespace, Terraform root, cluster> |
|---|---|

<One line for each environment left out, with the reason.>

**3. Changes by repo**

`<repo>`
- [ ] `<file>`: <resource, name and the settings that matter>

**4. Secrets and settings**

| Name | Kind | Comes from | Loaded by |
|---|---|---|---|
| `<NAME>` | <secret or plain> | <where the value is kept> | <only what needs it> |

<How the secret value is created and stored, without showing it.>

**5. Rollout order**
1. <Step, who does it, and the check that shows it worked. Say what breaks if it is done early.>

**6. Rotation and rollback**
- <How to change the secret later without an outage>
- <How to undo each risky step>

## Why
<One sentence: what needs this.>

## Done when
- [ ] <Outcomes someone can check with a command or by looking>

## Additional context
- Needed by <full URLs>
- Needs <admin or cluster access, and for which steps>
- Not included: <what a reader might expect to find here>
