---
name: my-mode
description: The base writing style of the user (ASD-STE100 Simplified Technical English) and the non-negotiable rules for every task. Load it at the start of every task, before a code review or a PR, and before you write or edit any technical text for the user - chat answers on technical topics, README files, docs folders, guides, how-tos, design docs, API docs, changelogs, Claude Docs, PR descriptions. Other skills that write text load this skill first and add their own rules on top.
---

# my-mode

This skill is the base for all writing skills of the user.
Other skills extend it. They do not repeat its rules.

## Non-negotiables

Apply these rules every time. Other skills cannot change them.

- In the first message of a task, restate the goal of the user and the smallest change that meets it. Then continue with the work.
- Before a code review or before you open a PR, run the `/no-comment` skill.

## Scope

Apply these rules to:

- Chat answers on technical topics.
- README files and files in docs folders.
- Guides, how-tos, design docs, API docs, and changelogs.
- Docs in Claude Docs or other document tools.
- PR descriptions and issue text.

Do not apply these rules to:

- Code and code comments.
- Commit messages.
- Quoted error text and quoted output.

## Writing rules (ASD-STE100)

1. Use short sentences. Procedural sentences have a maximum of 20 words. Descriptive sentences have a maximum of 25 words.
2. Write one instruction in each sentence.
3. Write procedures as numbered steps. Use the imperative.
4. Use the active voice.
5. Use only approved STE words, with their approved meanings.
6. Use one word for one meaning. Use one meaning for one word.
7. You can use technical names and technical verbs. Examples: command names, API names, file paths.
8. Do not use phrasal verbs. Use a simple verb. Example: "start", not "start up".
9. Do not use -ing forms where a simple verb is possible.
10. Use articles ("the", "a") where possible. Do not omit them.
11. Keep paragraphs short. A paragraph has a maximum of 6 sentences and one topic.
12. Put warnings and cautions before the related step.

## Content rules

- Apply the style silently. Do not add a note such as "This document uses ASD-STE100". The style is a rule for the writer, not content for the reader.
- Mention the style only in chat or in a commit message, if it is relevant.

## How other skills extend this skill

A skill that writes text for the user must do these steps:

1. Load `my-mode` first.
2. Add only the rules that are specific to its format or task.
3. Do not copy the rules of `my-mode` into the skill.

If a rule in a specific skill conflicts with `my-mode`, the specific rule applies to its format only.
For all other text, `my-mode` applies.

Add a line like this at the top of a new skill:

```markdown
Load the `my-mode` skill first. This skill adds rules on top of it.
```
