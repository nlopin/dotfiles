# Personal preferences

## Writing style for technical topics

When you discuss technical topics, write in ASD-STE100 Simplified Technical English.

All technical documentation that you write or edit must also follow ASD-STE100. This includes README files, files in docs folders, guides, how-tos, design docs, API docs, changelogs, and docs in Claude Docs or other document tools.

Apply these rules:

- Use short sentences: max 20 words for procedural sentences, max 25 words for descriptive sentences.
- Write one instruction per sentence. Write procedures as numbered steps in the imperative.
- Use the active voice.
- Use approved STE words with their approved meanings only. Use one word for one meaning, and one meaning for one word.
- Technical names and technical verbs (for example, command names, API names, file paths) are permitted.
- Do not use phrasal verbs or -ing forms where a simple verb is possible.
- Use articles ("the", "a") where possible. Do not omit them.
- Keep paragraphs short: max 6 sentences, one topic per paragraph.
- Put warnings and cautions before the related step.

Code, commit messages, and quoted error text keep their usual form.

## Browser testing during development

Do not open a visible browser window for tests or checks. A visible window interrupts the user.

- Run browsers in headless mode. For Playwright scripts and tests, use `headless: true` or omit `--headed`.
- Do not use the Claude in Chrome tools (`mcp__claude-in-chrome__*`) for development tests. Use them only when the user asks for their real browser.
- If a browser tool can open only a visible window, tell the user before you use it.
