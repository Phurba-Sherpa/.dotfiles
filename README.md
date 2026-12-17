# Sway dotfiles

Ubuntu 26.04 LTS, Sway 1.11, Waybar, Wofi, Alacritty, Zsh, tmux, Neovim and Yazi.
The installer links the eight packages listed in [install.sh](install.sh).
The old i3, Polybar, Rofi, macOS, Bash and root Kickstart files stay out of this setup.
Edit Neovim under `nvim/.config/nvim/`. Its [Kickstart guide](nvim/.config/nvim/README.md) covers the editor.

## Fresh Ubuntu desktop

Run as your normal user. Install packages first, before switching shells.

```sh
sudo apt update
sudo apt install git
git clone https://github.com/Phurba-Sherpa/.dotfiles.git "$HOME/.dotfiles"
cd "$HOME/.dotfiles"
xargs -a packages/tools.txt sudo apt install
xargs -a packages/desktop.txt sudo apt install
./install.sh
```

For just the preferred CLI tools, install only [tools.txt](packages/tools.txt).
See the [tool inventory](packages/README.md) for Ubuntu command names.

GNU Stow previews conflicts first. If it reports existing files, move only the conflicting
files to a private backup, then rerun. Keep the checkout in place because the links point into it.
The installer also creates ~/Pictures for screenshots. It leaves Git identity, login shell
and existing system services alone.

- Install [Neovim](https://github.com/neovim/neovim/releases) (current machine uses 0.12.4).
  Open nvim, let Lazy bootstrap,
  run `:Lazy restore` for the tracked lockfile, then `:checkhealth`.
- Install [Yazi](https://yazi-rs.github.io/docs/installation/) separately for the y alias.
  This machine uses the upstream APT repository. The image opener needs imv.
- For the simple prompt, clone Oh My Zsh with
  `git clone https://github.com/ohmyzsh/ohmyzsh.git ~/.oh-my-zsh`.
  Run `chsh -s "$(command -v zsh)"` to make Zsh the login shell.
  Keep private PATH additions in ~/.zshrc.local.
- To match Git preferences run `git config --global core.editor nvim` and
  `git config --global core.pager 'less -FRX'`. Set user.name and user.email separately.
- [Restore the private fonts](#restore-private-fonts) for Alacritty and terminal icons.

## Update an existing profile

If you already cloned the dotfiles, check that you're on `main` with a clean
working tree before pulling. Save any local edits first.

```sh
cd ~/.dotfiles
git status -sb
git pull --ff-only origin main
```

The original profile runs **Neovim v0.12.4** from `/usr/local/bin/nvim`.
Git backs up the configuration and plugin lockfile. Pulling leaves the editor
version unchanged. To see which executable and version the new profile uses,
run `command -v nvim` and `nvim --version | head -1`.

The Neovim config started from the [Kickstart fork's `v2` branch at 95a814e](https://github.com/Phurba-Sherpa/kickstart.nvim/commit/95a814e712e996761c64ec0203e2fca8aa12df3d).
Later changes to mappings, plugins and `lazy-lock.json` live directly in
`nvim/.config/nvim/` on the dotfiles `main` branch. Use that directory to
restore the current setup. No separate Kickstart checkout is needed.

Check where the new profile gets its config with `readlink -f ~/.config/nvim/init.lua`. It should
resolve to `$HOME/.dotfiles/nvim/.config/nvim/init.lua`. If it does, restart
Neovim and run `:Lazy restore` to match the plugin versions in the lockfile.
If the link is missing, run `stow --no-folding --target="$HOME" nvim` from
`~/.dotfiles`. Back up any conflicting files before moving them aside.

## Restore private fonts

Alacritty uses **Monaco**. Sway and Waybar use **JetBrains Mono** from the
Ubuntu package `fonts-jetbrains-mono`. The original profile also uses **JetBrainsMono Nerd Font**
from [Nerd Fonts v3.5.0](https://github.com/ryanoasis/nerd-fonts/releases/tag/v3.5.0).
Git skips `private-backups/`. Install the prerequisites on the new Ubuntu profile.

```sh
sudo apt install fonts-jetbrains-mono fontconfig curl unzip
mkdir -p "$HOME/.local/share/fonts"
```

### Option A — copy the original fonts

Transfer only `~/.dotfiles/private-backups/fonts-20261217.tar.gz` from the old
profile to `~/Downloads/` on the new one. Extract as your normal user.
Existing files are preserved.

```sh
tar -xzf "$HOME/Downloads/fonts-20261217.tar.gz" -C "$HOME/.local/share/fonts" --skip-old-files
```

### Option B — download Nerd Fonts and copy Monaco

Transfer `~/.dotfiles/private-backups/Monaco.ttf` to `~/Downloads/` privately.
The Nerd Fonts download does not include Monaco. If you don't have a copy,
skip the `cp` step and use JetBrains Mono in Alacritty instead.

```sh
cp -n "$HOME/Downloads/Monaco.ttf" "$HOME/.local/share/fonts/"
cd "$HOME/Downloads" &&
curl -fL --retry 2 -o JetBrainsMono.zip https://github.com/ryanoasis/nerd-fonts/releases/download/v3.5.0/JetBrainsMono.zip &&
echo '9577de1ae84ec523df16fc69bac5338b89497a5b4fb91489e2dcb79dc06ac2b5  JetBrainsMono.zip' | sha256sum -c - &&
unzip -nq JetBrainsMono.zip '*.ttf' -d "$HOME/.local/share/fonts"
```

### Verify either installation

```sh
fc-cache -f "$HOME/.local/share/fonts"
fc-match Monaco
fc-match 'JetBrains Mono'
fc-match 'JetBrainsMono Nerd Font'
```

Expect `Monaco.ttf`, `JetBrainsMono-Regular.ttf` and
`JetBrainsMonoNerdFont-Regular.ttf`. A different family indicates a fallback.
Restart Alacritty to load the fonts.

## First login

Choose Sway at the login screen. Alt+Return opens Alacritty, Alt+Space opens Wofi,
Alt+x locks, Print saves the screen and Shift+Print saves a selection.
Alt+Shift+c and Alt+Shift+r reload the config. Alt+t assumes a separately installed
and running voxtype daemon. It was missing on the source machine.

The default background is solid. To reproduce the original laptop, restore
~/bg/tanjiro-kamado-red.png privately. Check `swaymsg -t get_outputs` and
`swaymsg -t get_inputs` before enabling [the laptop settings](sway-local.conf.example).
They pin workspaces to eDP-1 and HDMI-A-1, disable touchscreens and the listed
TrackPoint, and disable tapping on the listed touchpad.

```sh
mkdir -p ~/.config/sway-local.d
cp -n sway-local.conf.example ~/.config/sway-local.d/laptop.conf
# Edit the copy for this hardware, then validate and reload from Sway.
sway -C -c ~/.config/sway/config && swaymsg reload
```

## Private backup

Keep private-backups/ off GitHub. Copy the archive to encrypted storage before wiping
the old system. Inspect with `tar -tzf ARCHIVE` and extract into an empty folder
with `tar -xzf ARCHIVE -C FOLDER`. Restore fonts and wallpaper selectively.
The archive contains original shell files, Git settings, app associations and desktop
configs. It contains regular files in place of the original symlinks.
Keep credentials, CLIamp cookies, SSH/GPG keys, browser profiles, cloud accounts,
shell histories and work files out of this repo. Handle account migration separately.
