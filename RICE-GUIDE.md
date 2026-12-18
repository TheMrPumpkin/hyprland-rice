# Catppuccin rice: terminal tools

## 1. Install (one time)

Official repos (needs your sudo password):

```bash
sudo pacman -S --needed rmpc mpd mpc ncmpcpp gammastep yazi lazygit fd mpv
```

AUR extras:

```bash
yay -S --needed cbonsai pipes.sh ani-cli tty-clock
```

Start the music server now and on every login:

```bash
systemctl --user enable --now mpd
```

Put your music files in `~/Music` (mpd scans it automatically).

## 2. How to start each one

| Command | What it is |
|---|---|
| `fastfetch` | System info with the Arch logo (opens automatically in new kitty windows if your shell runs it) |
| `cava` | Music visualizer (purple/blue gradient). Play any audio. `q` quits |
| `rmpc` | Music player from his video (Catppuccin theme). `?` shows keys, `q` quits |
| `ncmpcpp` | Older music player for the same mpd library. `1`-`8` switch screens, `q` quits |
| `mpc update` | Rescan `~/Music` after adding songs |
| `btop` | System monitor (CPU, RAM, GPU, processes). `q` quits |
| `yazi` | File manager with image previews. `q` quits |
| `lazygit` | Git UI, run inside a git folder. `q` quits |
| `cmatrix` | Matrix rain. `q` quits |
| `asciiquarium` | Fish tank from the video (install: `sudo pacman -S asciiquarium`). `q` quits |
| `cbonsai -l` | Growing bonsai tree (`-l` = live). `q` quits |
| `pipes.sh` | Animated pipes screensaver. Ctrl+C quits |
| `tty-clock -c -C 4` | Big centered clock in blue. `q` quits |
| `ani-cli` | Search and watch anime from the terminal (plays in mpv) |
| `gammastep` | Warm night-light filter (set your lat/lon in config.ini). Ctrl+C stops |

## 3. The video's desktop, window by window

Open each in its own kitty window (Super+T or Super+Return):

1. `btop`
2. `fastfetch`
3. `cava`
4. `cbonsai -l -i` (tree keeps growing)
5. `rmpc` (album art shows on the left)
6. `asciiquarium`
7. `cmatrix -b -C blue`

## 3b. Music setup like the video

Split kitty or open two windows side by side:

1. Left: `rmpc`
2. Right: `cava`

## 4. Menus

| Command | What it opens |
|---|---|
| `go-menu` (Win+Space) | "Go..." main menu: Apps, Learn, Trigger, Style, Setup, Install, Remove, Update, About, System |
| In the Go menu | Enter or → opens, Esc or ← goes back, Esc on the main menu closes it |
| `go-menu style` | Jump straight to a section (any section name works) |
| `style-picker wallpaper` | Slanted-card wallpaper picker |
| `style-picker theme` | Slanted-card theme picker |

## 5. Desktop shortcuts (HyDE)

- Super+Shift+W: wallpaper picker (109 Catppuccin wallpapers)
- Super+Shift+T: theme picker
- Super+L: lockscreen
- Waybar power button: 2x2 logout menu

## 6. Rollback

- Everything: `rm -rf ~/.config && cp -a ~/.config.backup-2026-12-18 ~/.config`
- Theme only: `hyde-shell theme.switch -s "Rosé Pine"`
- Remove tools: `sudo pacman -Rns rmpc mpd mpc ncmpcpp gammastep yazi lazygit fd mpv` and `yay -Rns cbonsai pipes.sh ani-cli`
