---
name: draw
description: Draw a real picture that opens in a tmux popup beside the chat. Use when the user asks to draw, sketch or show a diagram of something (a flow, services, states, tables, what a change does), or to show an image file in the terminal.
---

# Draw beside the chat

The `draw` command adds the picture to a small strip above the chat, which lists this chat's numbered pictures. The user opens one from there, now or later; you can't open it for them. It needs tmux: when it says why it can't draw, tell the user and draw with text instead.

## 1. Get the facts

Draw what the code, issue or conversation says. A guess gets a dashed line and the label "guess".

## 2. Draw one idea, minimal

A picture is **signal**: it shows the one thing the user asked, at a glance, and your text carries the details. Write the answer as one plain sentence first, then draw its nouns as boxes and its verbs as arrows: 3 to 5 boxes. A step in between that the sentence doesn't name stays in the text. A bigger topic becomes a second picture, which you offer.

`draw` brings the look: one color, thin lines, small arrows, nothing filled. Keep it by setting only structure and labels:

    draw -t "Ticket to GitHub" <<'EOF'
    digraph {
      rankdir=LR
      app [label="Support app"]
      queue [label="Queue"]
      github [label="GitHub issue"]
      app -> queue -> github
    }
    EOF

- Labels of one to three everyday words on one line. Technical names, files, IDs and settings go in your text.
- An arrow gets a label only when its meaning isn't clear from the two boxes; with `TB`, start it with a space (`" sends"`) to keep it off the line.
- Emphasis without color: `penwidth=1.8` on the one box or arrow that is the point, `style=dashed` for removed, failing or guessed. Say in the text which one it means.
- `subgraph cluster_x { label="…" … }` only when the border itself is the answer, such as what runs in which cluster.
- The title is two to four words that the user will recognize in the strip next week.
- A picture that already exists: `draw -t "Title" file.png`.

## 3. Check it

`draw` prints the size and a file to check. Read that file once: every label readable, no line through a box, and it says what you mean. When `draw` says "too full", nothing was saved: draw a simpler one. `-f` saves it anyway, for the rare picture that would be wrong without the extra part. Below 70%, make it fit: change `rankdir` (`LR` for a wide popup, `TB` for a tall one), shorten labels, or split it. A better version of the picture you just drew goes in its place: `draw -r <number>`.

## 4. Say what it shows

At most three sentences in total: what the picture shows, and what a thick or dashed line means. The picture replaces the explanation; offer the details in one line, and give them when asked. Name it by its number. Say how to open it: `Ctrl-a V`, then `Enter`.

## Earlier pictures

"Picture 2" or "the one about the queue" is an earlier one: `draw --list` gives each number, title and source. Read the source to answer questions about it.

**Edit** ("change", "add", "Edit picture 2 (…): …"): read its source, change only what was asked, and put it back in the same place with `draw -r 2 <<'EOF'`. The title stays unless `-t` gives a new one. The version before is next to it as `002.prev`: "undo" is `draw -r 2 < …/002.prev`. "Another version" or "keep the old one" means a new picture instead. A picture without a source, such as a screenshot, can't be edited: say so and offer to draw it as a graph.
