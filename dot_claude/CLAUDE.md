# Personal preferences

## Writing style

Load the `my-mode` skill before you write text for the user, unless the user tells you to use a different style. The skill contains the writing rules and the list of text types that they apply to.

## Browser testing during development

Do not open a visible browser window for tests or checks. A visible window interrupts the user.

- Run browsers in headless mode. For Playwright scripts and tests, use `headless: true` or omit `--headed`.
- Do not use the Claude in Chrome tools (`mcp__claude-in-chrome__*`) for development tests. Use them only when the user asks for their real browser.
- If a browser tool can open only a visible window, tell the user before you use it.
