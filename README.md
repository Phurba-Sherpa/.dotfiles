# Sway dotfiles

Ubuntu 26.04 LTS, Sway 1.11, Waybar, Wofi, Alacritty, Zsh, tmux, Neovim and Yazi.
The installer links the eight packages listed in [install.sh](install.sh).
The old i3, Polybar, Rofi, macOS, Bash and root Kickstart files stay out of this setup.
Edit Neovim under `nvim/.config/nvim/`. Its [Kickstart guide](nvim/.config/nvim/README.md) covers the editor.

Already ran `./install.sh`? Start with [Update an existing profile](#update-an-existing-profile).

## Fresh Ubuntu desktop

Run as your normal user. Install packages first, before switching shells.

```sh
sudo apt update
sudo apt install git gh fontconfig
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

The December 17 update only changed this README in the public repo. If you
already ran the installer, keep your existing links. No reinstall is needed.

1. Pull the guide. Check that you're on `main` and save any local edits before pulling.
2. [Restore the fonts](#restore-private-fonts) if any font matches are missing or wrong.
3. [Check Neovim](#check-neovim) if you haven't restored the plugins yet.
4. [Check Wofi and the wallpaper](#first-login) if the desktop looks different.
5. Complete the [pre-wipe checks](#private-backup) while the old machine is available.

```sh
cd ~/.dotfiles
git status -sb
git pull --ff-only origin main
```

## Check Neovim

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

Check the new profile first. Fontconfig can silently substitute another font.

```sh
fc-match Monaco
fc-match 'JetBrains Mono'
fc-match 'JetBrainsMono Nerd Font'
```

| Font | Expected match |
| --- | --- |
| Monaco for Alacritty | `Monaco.ttf` |
| JetBrains Mono for Sway and Waybar | `JetBrainsMono-Regular.ttf` |
| JetBrainsMono Nerd Font for icons | `JetBrainsMonoNerdFont-Regular.ttf` |

If all three match, skip the font setup. Otherwise choose one method below.
The public installer only creates links. Restart Alacritty after installing fonts.

### Restore the original fonts from GitHub

This includes Monaco and the Nerd Fonts. No files from the old computer are
needed. Use the GitHub account with access to the private backup. Skip login
if `gh auth status` already shows `Phurba-Sherpa` as active.

```sh
sudo apt install git gh fontconfig fonts-jetbrains-mono
gh auth login --hostname github.com --git-protocol https --web
gh auth setup-git
git clone https://github.com/Phurba-Sherpa/dotfiles-private.git "$HOME/.dotfiles-private"
"$HOME/.dotfiles-private/restore-fonts.sh"
```

If the private clone already exists, replace the clone command with
`git -C ~/.dotfiles-private pull --ff-only`. The script keeps existing files,
refreshes the font cache and prints the three matches. Check them against the table.

### Install JetBrains fonts independently

Use this option if you already have Monaco or prefer another terminal font.
The download matches the original Nerd Fonts v3.5.0 release. Monaco is separate.
Without Monaco, Alacritty will use a fallback unless you change its font family.

```sh
sudo apt install fonts-jetbrains-mono fontconfig curl unzip
mkdir -p "$HOME/.local/share/fonts"
(
  set -e
  cd "$(mktemp -d)"
  curl -fL --retry 2 -o JetBrainsMono.zip https://github.com/ryanoasis/nerd-fonts/releases/download/v3.5.0/JetBrainsMono.zip
  echo '9577de1ae84ec523df16fc69bac5338b89497a5b4fb91489e2dcb79dc06ac2b5  JetBrainsMono.zip' | sha256sum -c -
  unzip -nq JetBrainsMono.zip '*.ttf' -d "$HOME/.local/share/fonts"
  fc-cache -f "$HOME/.local/share/fonts"
)
```

## Optional wallpaper

If you cloned the private repo, copy the original wallpaper with

```sh
mkdir -p ~/bg
cp -n ~/.dotfiles-private/home/bg/tanjiro-kamado-red.png ~/bg/
```

## First login

Choose Sway at the login screen. Alt+Return opens Alacritty, Alt+Space opens Wofi,
Alt+x locks, Print saves the screen and Shift+Print saves a selection.
Alt+Shift+c and Alt+Shift+r reload the config. Alt+t assumes a separately installed
and running voxtype daemon. It was missing on the source machine.

If Alt+Space opens a light launcher, Wofi follows the GTK theme. The original
profile used Yaru-dark. Test it for one launch from a Sway terminal with
`GTK_THEME=Yaru-dark wofi --show drun --insensitive`. If you prefer it, add
the following line to `~/.config/sway-local.d/launcher.conf` after creating
the directory. Reload Sway with Alt+Shift+c.

```text
bindsym --no-warn $mod+space exec env GTK_THEME=Yaru-dark wofi --show drun --insensitive
```

The default background is solid. The laptop settings use the wallpaper restored above. Check `swaymsg -t get_outputs` and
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

The private clone contains the original desktop snapshot under `home/`, including
hidden files. Use `ls -la ~/.dotfiles-private/home` to inspect it. Review hardware
settings, shell paths and Git identity before copying individual files.
The private README also covers the tool inventory and separate Kickstart history.

Before wiping the old machine, verify on the new one that you can sign in
to GitHub with two-factor authentication, open the private clone, launch Sway
and Alacritty, and open a project in Neovim. Run `:checkhealth` and check
your usual keymaps and language servers. Back up credentials, personal
documents, work projects and browser data separately. Keep `private-backups/`
out of the public repository.
