# Application theme integration

## Source of truth

Omarchy generates the active application palette from the selected theme's
`colors.toml`. The current palette is available at:

    ~/.local/state/omarchy/current/theme/colors.toml

Application configuration should consume this palette where practical instead
of maintaining another copy of the GitHub Dark Dimmed hex values. Home Manager
continues to own personal application settings; Omarchy owns the selected
desktop palette.

## Current integrations

| Application | Configuration | How it follows the theme | Refresh behavior |
| --- | --- | --- | --- |
| Ghostty | `home/programs/ghostty.nix` | Imports Omarchy's generated `ghostty.conf` from the active theme directory. | Omarchy retints/restarts terminals during theme activation. |
| qutebrowser | `config/qutebrowser/config.py` | Reads the active `colors.toml` at startup using Python's standard-library `tomllib`; GitHub Dark Dimmed values are the fallback. | Restart qutebrowser after switching Omarchy themes. |
| Neovim | `nvim/lua/plugins/colorscheme.lua` (Git submodule) | Uses `projekt0n/github-nvim-theme` and the `github_dark_dimmed` colorscheme. | Neovim keeps its current colorscheme; restart or run the colorscheme command if changing it manually. |
| tmux | `config/tmux/tmux.conf` | Uses terminal ANSI roles (`blue`, `brightblack`, `black`, and related names), so Ghostty's generated palette supplies the actual colors. | Omarchy runs its tmux retint command during theme activation. |
| Starship | `home/programs/starship.nix` | Uses named terminal colors rather than a second hex palette. Those ANSI colors come from Ghostty's active palette; prompt and Git status colors now follow semantic roles. | New prompts use the current terminal palette. |
| fzf / sessionizer | `scripts/tmux-sessionizer` | Uses ANSI terminal colors for headings; it inherits Ghostty's palette. | Inherits the palette from the terminal when launched. |

## Palette roles

Use the following roles consistently when adding or changing application
styling:

- `background`: main canvas.
- `dark_background`: inset surfaces.
- `darker_background`: deepest surfaces and scrims.
- `lighter_background`: raised surfaces.
- `foreground`: primary readable text.
- `dark_foreground`: secondary text and subdued neutral details.
- `light_foreground`: emphasized readable text.
- `bright_foreground`: highest-priority text and terminal cursor.
- `accent` / `blue`: interactive emphasis, focus, links and selection.
- `selection`: selected text or rows.
- `red`, `yellow`, `green`, `cyan`: danger, warning, success and information.
- `orange`, `magenta`, `brown`: technical content, not decorative shell accents.

The application may have derived surfaces such as tinted insert or error
backgrounds. Keep those subtle and document them next to the app configuration;
do not introduce unrelated accent colors.

## Ownership and boundaries

- Keep Omarchy-generated Ghostty files out of Home Manager's generated config.
  The Ghostty config should import the active file rather than copy its colors.
- Keep the Neovim plugin and plugin lock owned by the Neovim submodule. Do not
  replace the existing GitHub Dark Dimmed colorscheme with a second theme.
- Keep qutebrowser's chrome colors in its own config, but read the active
  Omarchy palette at startup. Do not force websites into a global dark-mode
  transformation; the browser's preferred color scheme remains dark while
  website dark-mode behavior stays user-controlled.
- Keep tmux and Starship using terminal color names where possible. This lets
  the terminal palette do the work and avoids separate hardcoded palettes.
- Avoid custom palette copies in unrelated modules. If an app cannot read
  `colors.toml` directly, document the adapter and its refresh behavior.

## Planned follow-up

1. Verify the revised Starship prompt in a real terminal, especially the
   per-state Git status indicators and the neutral branch / commit labels.
2. Review Neovim's custom highlight overrides (Visual and mini.statusline) for
   consistency with the active Omarchy tokens while preserving the existing
   GitHub Dark Dimmed colorscheme.
3. Verify qutebrowser's palette reload by restarting it after an Omarchy theme
   switch. Its Python configuration reads the active palette once at startup.
4. Add other applications only when they are actually installed and used, and
   only when they have a supported theme surface.
