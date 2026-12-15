# Dotfiles

Personal chezmoi dotfiles, public on Codeberg: Ubuntu, niri + DMS, Alacritty, zellij, Neovim, bash, Rosé Pine.

## Layout

- `home/.chezmoitemplates/agents/`: agent guidelines shared by Claude and Codex; edit them there, not in the `.tmpl` files.
- `home/dot_agents/skills/`: agent skills, linked into `~/.claude/skills/`.
- `home/.chezmoiexternal.toml`: zjstatus from the Kasui92 fork release; back to dj95 once dj95/zjstatus#322, #323, #328, #329 are released.
- bash: aliases only in `als/`, functions only in `fns/`; sourced files start with a bash shebang.

## chezmoi rules

- `exact_` covers only its own directory: nested nvim directories need their own prefix.
- Never `exact_`: `~/.local/bin`, `~/.ssh`, `~/.config/git`, `~/.claude`, `~/.claude/skills`, `~/.codex`.
- Work config lives in `cmw`: no work hosts, emails or includes here. Project `.zellij/services.kdl` layouts (`zs`) live in the project or in `cmw`.
- Secrets come from Bitwarden (`bwu`), never from the repo.

## Keys

- Each layer owns its keys: niri Super, zellij `unlock-first` preset plus an Alt layer, Neovim everything else; Neovim uses no Alt keys that zellij binds.
- Neovim is modelled on craftzdog's dotfiles; state any divergence in a comment. Current ones: mini.clue menus (`;` alone is `;<CR>`), `te` opens oil on the cwd.
- New `<leader>` keys go in an existing area (the mini.clue groups in `plugins/ui.lua`); action icons go in the mapping `desc`.

## Checks

- `nvim --headless +qa` starts without messages.
- `~/.local/share/nvim/mason/bin/stylua --check home/dot_config/exact_nvim` (stylua is not on `PATH`).
- `zellij setup --check` reports the config as well defined.
- `gitleaks git` on the whole history.
