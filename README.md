# dotfiles

Shell, git, Neovim, and Claude Code configuration for all my machines.
[chezmoi](https://www.chezmoi.io) manages the files. Templates handle the differences between macOS and Linux.

## Contents

| Path | Description |
| --- | --- |
| `~/.config/shell/aliases.sh` | Shared aliases. zsh and fish both read this file. |
| `~/.zshrc`, `~/.zshenv` | zsh with the pure prompt, autosuggestions, syntax highlighting, fzf, zoxide, and mise. |
| `~/.config/fish/` | fish configuration (macOS only). |
| `~/.gitconfig`, `~/.config/git/ignore` | git configuration. |
| `~/.config/nvim/` | Neovim configuration (based on kickstart.nvim). |
| `~/.config/mise/config.toml` | CLI tools for Linux. mise installs them for the user, without sudo. |
| `~/.claude/` | Claude Code: `CLAUDE.md`, `settings.json`, the status line, and custom skills. |

`.chezmoiexternal.toml` clones the zsh plugins into `~/.local/share/zsh/plugins`.

## Set up a new machine

1. Install chezmoi and apply the configuration:

   ```sh
   sh -c "$(curl -fsLS get.chezmoi.io)" -- -b ~/.local/bin init --apply nlopin
   ```

2. Read the output. On Linux, the output shows the commands that need sudo.
3. Install the missing system packages (Linux):

   ```sh
   sudo apt install -y zsh build-essential unzip libatomic1
   ```

4. Set zsh as the login shell:

   ```sh
   chsh -s "$(command -v zsh)"
   ```

5. Run `chezmoi apply` again to finish the checks.
6. Log out and log in again.

## Change the configuration

1. Edit the file through chezmoi, for example `chezmoi edit ~/.zshrc`.
2. Run `chezmoi apply` to write the change to the home directory.
3. Commit and push the change:

   ```sh
   chezmoi cd
   git commit -am "Describe the change"
   git push
   exit
   ```

4. On the other machines, run `chezmoi update` (alias `czu`).

If a program changes a managed file (for example, Claude Code writes `~/.claude/settings.json`), run `chezmoi diff`.
For a file that is not a template, run `chezmoi re-add <file>` to keep the change.
For a template (`.tmpl`), copy the change into the template with `chezmoi edit <file>`.

## Add a Claude Code skill

1. Create the skill in `~/.claude/skills/<name>/SKILL.md`.
2. Run `chezmoi add ~/.claude/skills/<name>`.
3. Commit and push the change.

Skills from the claude.ai account sync automatically after login. The rex and herdr apps install their own skills. chezmoi does not manage these skills.

## Machine-specific settings

Put settings that apply to one machine only in these files. chezmoi does not manage them.

- `~/.zshrc.local`
- `~/.gitconfig.local`

> **Warning:** This repository is public. Do not add secrets, tokens, or private keys.
