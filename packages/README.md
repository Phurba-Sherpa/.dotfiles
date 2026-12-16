# Tool inventory

Checked on Ubuntu 26.04, 16 December 2026. The [preferred CLI tools](tools.txt) cover 15 commands in 14 Ubuntu packages.
Run this from the repository root to install just those tools.

```sh
xargs -a packages/tools.txt sudo apt install
```

For a full setup, install [Sway dependencies](desktop.txt) as well.
Preview both package lists together with the following command.

```sh
cat packages/desktop.txt packages/tools.txt | xargs apt-get --simulate install
```

## Preferred commands

| Command | Ubuntu package | Use |
| --- | --- | --- |
| curl | curl | HTTP requests and downloads |
| wl-copy, wl-paste | wl-clipboard | Wayland clipboard |
| batcat | bat | Highlighted file output, also used by the cat alias |
| fzf | fzf | Fuzzy search and Zsh history search |
| fdfind | fd-find | Find files |
| rg | ripgrep | Search file contents |
| eza, tree | eza, tree | Directory listings |
| jq | jq | Query JSON |
| gh | gh | GitHub CLI |
| git | git | Version control |
| tmux | tmux | Terminal sessions |
| ffmpeg | ffmpeg | Audio and video conversion |
| tree-sitter | tree-sitter-cli | Generate and test parsers |

## Desktop commands

| Command | Ubuntu package | Use |
| --- | --- | --- |
| grimshot, grim, slurp | grimshot, grim, slurp | Screenshots and area selection |
| wpctl | wireplumber | Audio controls |
| imv-wayland | imv | Image viewer |

On this machine, use batcat and fdfind directly. For shorter interactive names,
add `alias bat=batcat` and `alias fd=fdfind` to ~/.zshrc.local.
Yazi's image opener calls imv. If only imv-wayland exists, change the opener
in ~/.config/yazi/yazi.toml to `run = 'imv-wayland "$@"'`.
The desktop list adds xclip for the tmux copy binding. It was absent at audit time.
