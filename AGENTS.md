# Dotfiles

Personal chezmoi dotfiles, public on Codeberg: Ubuntu, niri + DMS, Alacritty, zellij, Neovim 0.12, bash, Rosé Pine.

## Layout

- `.chezmoiroot` is `home/`; the repo root is not applied.
- `home/.chezmoitemplates/`: zellij keybinds and plugins; agent guidelines shared by `private_dot_claude/CLAUDE.md.tmpl` and `dot_codex/AGENTS.md.tmpl`.
- `home/dot_agents/skills/`: agent skills, linked into `~/.claude/skills/`.
- `home/.chezmoiexternal.toml`: zjstatus from the Kasui92 fork release; back to dj95 once dj95/zjstatus#322, #323, #328, #329 are released.
- `home/dot_config/exact_nvim/`: plugins in `lua/kasui92/plugins/` (list in `init.lua`), helpers on `Kasui92` (`lua/kasui92/utils/`), servers in `after/lsp/`.
- `home/dot_config/bash/`: settings in `rc`, `env/`, `shell`, `prompt`, `init`; aliases only in `als/`, functions only in `fns/`. Sourced files start with a bash shebang.

## chezmoi rules

- Edit the source, then `chezmoi diff` and `chezmoi apply <target>`.
- `exact_` covers only its own directory: nested nvim directories need their own prefix.
- Never `exact_`: `~/.local/bin`, `~/.ssh`, `~/.config/git`, `~/.claude`, `~/.claude/skills`, `~/.codex`.
- Work config lives in `cmw`: no work hosts, emails or includes here.
- Secrets come from Bitwarden (`bwu`), never from the repo.

## Keys

Each layer owns its keys:

- niri: Super.
- zellij: native `unlock-first` preset plus an Alt layer (`keybinds.kdl`).
- Neovim, modelled on craftzdog's dotfiles; state any divergence:
  - Motions: `g`, `[`/`]`, text objects; `[e` `]e` move lines.
  - `;` pickers, `;g` lazygit, `\\` buffers.
  - `s` windows: `ss` `sv` split, `sh` `sj` `sk` `sl` focus, `sf` `sF` oil.
  - `<leader>` + area: `c` code, `g` git, `d` codediff, `y` yank, `u` toggles, `q` session, `a` Claude, `b` buffers, `n` npm, `<tab>` tabpages.
  - Divergence: mini.clue menus on `<Leader>`, `;`, `[`, `]`, `z`, registers and marks; `;` alone is `;<CR>`; action icons go in the mapping `desc`.
  - No Alt keys that zellij binds.

## Project services in zellij

`zs` opens a "services" tab from `<git root>/.zellij/services.kdl`; these layouts live in the project or in `cmw`.

## Checks

- `nvim --headless +qa` starts without messages.
- `zellij setup --check` reports the config as well defined.
- `gitleaks git` on the whole history.
