# Sway dotfiles

Ubuntu 26.04 LTS, Sway 1.11, Waybar, Wofi, Alacritty, Zsh, tmux, Neovim and Yazi.
The installer links the eight packages listed in [install.sh](install.sh).
The old i3, Polybar, Rofi, macOS, Bash and root Kickstart files stay out of this setup.
Edit Neovim under `nvim/.config/nvim/`. Its [Kickstart guide](nvim/.config/nvim/README.md) covers the editor.

## Fresh Ubuntu desktop

Run as your normal user. Install packages first, before switching shells.

```sh
sudo apt update
sudo apt install git stow sway swaybg swaylock waybar wofi alacritty xwayland \
  brightnessctl network-manager-applet wireplumber pipewire-pulse dbus-user-session \
  xdg-desktop-portal-wlr grimshot grim slurp wl-clipboard fonts-jetbrains-mono \
  tmux xclip zsh fzf bat eza imv ripgrep fd-find build-essential curl unzip
git clone https://github.com/Phurba-Sherpa/.dotfiles.git "$HOME/.dotfiles"
cd "$HOME/.dotfiles"
./install.sh
```

GNU Stow previews conflicts first. If it reports existing files, move only the conflicting
files to a private backup, then rerun. Keep the checkout in place because the links point into it.
The installer also creates ~/Pictures for screenshots. It leaves Git identity, login shell
and existing system services alone.

- Install [Neovim](https://github.com/neovim/neovim/releases) (current machine uses 0.12.4),
  the tree-sitter CLI and Node.js/npm for development tools. Open nvim, let Lazy bootstrap,
  run `:Lazy restore` for the tracked lockfile, then `:checkhealth`.
- Install [Yazi](https://yazi-rs.github.io/docs/installation/) separately for the y alias.
  This machine uses the upstream APT repository. The image opener needs imv.
- For the simple prompt, clone Oh My Zsh with
  `git clone https://github.com/ohmyzsh/ohmyzsh.git ~/.oh-my-zsh`.
  Run `chsh -s "$(command -v zsh)"` to make Zsh the login shell.
  NVM, Cargo, Angular CLI and OpenCode are optional. Keep private PATH additions in ~/.zshrc.local.
- To match Git preferences run `git config --global core.editor nvim` and
  `git config --global core.pager 'less -FRX'`. Set user.name and user.email separately.
- Restore Monaco from your own copy into ~/.local/share/fonts and run `fc-cache -f`,
  or change the font family in alacritty/.config/alacritty/alacritty.toml to JetBrains Mono.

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
