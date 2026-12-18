# hyprland-rice

## Built on HyDE

**This rice is built on [HyDE](https://github.com/HyDE-Project/HyDE)**
(https://github.com/HyDE-Project/HyDE), the Hyprland desktop for Arch Linux.

It is not a standalone setup. It is a customization layer on top of HyDE's dotfiles, so install
HyDE first (see [Quick start](#quick-start-on-another-pc)). All credit for the base (scripts,
themes, Waybar modules, wallbash colors) goes to the HyDE project.

- HyDE: https://github.com/HyDE-Project/HyDE
- HyDE docs: https://hydeproject.pages.dev
- This repo: https://github.com/TheMrPumpkin/hyprland-rice

Arch + Hyprland (Lua config) + HyDE, themed Catppuccin Mocha in the style of
[PrawnBalls' dotfiles](https://github.com/PrawnBalls/dotfiles) (also built on HyDE).

## Preview (20 seconds)

[![20-second tour of the rice](media/rice-showcase.gif)](media/rice-showcase.mp4)

Full quality video (1080p): [media/rice-showcase.mp4](media/rice-showcase.mp4)

![Desktop with a glass kitty terminal running fastfetch](screenshots/desktop-terminals.png)

Configs live in `.config/`. Hyprland config: `.config/hypr/hyprland.lua`.
Scripts live in `.local/bin`, `.local/lib` and `.local/share`.

## Quick start (on another PC)

You need Arch Linux (or an Arch-based distro). Run every command as your normal user, never with `sudo` unless it says so.

**1. Install HyDE** (skip if you already have it), then reboot and log in to Hyprland:

```bash
sudo pacman -S --needed git base-devel
git clone --depth 1 https://github.com/HyDE-Project/HyDE ~/HyDE
cd ~/HyDE/Scripts
./install.sh
```

**2. Download this rice:**

```bash
git clone https://github.com/TheMrPumpkin/hyprland-rice ~/hyprland-rice
cd ~/hyprland-rice
```

**3. Point the configs at your home folder.** Some files use the placeholder path `/home/USER`.
This replaces it with your own home folder (for example `/home/alex`), so it works for any username:

```bash
grep -rlI /home/USER . --exclude-dir=.git | xargs -r sed -i "s|/home/USER|$HOME|g"
```

**4. Back up your current configs:**

```bash
cp -a ~/.config ~/.config.bak-$(date +%F)
cp -a ~/.local ~/.local.bak-$(date +%F)
```

**5. Copy the rice in:**

```bash
cp -a .config/. ~/.config/
cp -a .local/. ~/.local/
cp .zshenv ~/
```

**6. Install the extra tools:**

```bash
sudo pacman -S --needed rmpc mpd mpc ncmpcpp gammastep yazi lazygit fd mpv btop cava fastfetch asciiquarium neovim kitty
yay -S --needed cbonsai pipes.sh ani-cli tty-clock
```

**7. Turn it on:**

```bash
hyde-shell theme.switch -s "Catppuccin Mocha"
hyde-shell workflows --set 01-default
hyprctl reload
```

Then:

- Press **Win+Alt+Up** until the bar shows the `prawnballs` layout (or pick it in Go menu, then Style).
- Press **Win+Shift+A** and pick **style_clean** for the clean app launcher.
- Run `nvim` once. LazyVim installs its plugins by itself on the first start, so wait for it to finish.

**8. Change these for your PC:**

- **Monitors:** the `hl.monitor({...})` blocks near the top of `~/.config/hypr/hyprland.lua` are set for
  the original screens (`DP-1` and `HDMI-A-1`). Run `hyprctl monitors` to see your screen names, then
  edit or delete those blocks.
- **Night light:** set your own `lat` and `lon` in `~/.config/gammastep/config.ini`.

To undo everything, copy the backups from step 4 back over `~/.config` and `~/.local`.

## What's in it

### Catppuccin Mocha theme

- HyDE theme set to **Catppuccin Mocha**. Window borders use the theme's lavender to peach gradient.
- **Glass only where it helps:** kitty, VSCodium, Kate and Dolphin are see-through with blur. Firefox
  and games stay solid (`active_opacity = 1.0` in `hyprland.lua`, plus the `glass-effect-all` window rule).
- HyDE workflow set to **Default**. The Editing workflow turns blur off, so the glass looks flat there.
  To switch back: `hyde-shell workflows --set 01-default`.

### Waybar

Layout `.config/waybar/layouts/prawnballs.jsonc`: floating pills on a dark strip, CPU/GPU
temperatures on the left, workspaces in the middle, and the power button opens the 2x2 logout grid.
The strip comes from `.config/waybar/user-style.css`.

### Go menu (Win+Space)

![Go menu](screenshots/go-menu.png)

`go-menu` is a rofi menu with Apps, Learn, Trigger, Style, Setup, Install, Remove, Update, About
and System.

- **Enter** or **→** opens an item. **Esc** or **←** goes back, and Esc on the main menu closes it.
- **Install** and **Remove** search packages with fzf, with a preview of each one.
- **Reboot** and **Shutdown** ask you to confirm first.
- `go-menu style` (or any other section name) opens one section directly.

Files: `.local/bin/go-menu`, `.local/share/rofi/themes/go.rasi`.

### App launcher (Win+A)

![App launcher](screenshots/app-launcher.png)

New HyDE launcher style **`style_clean`**: one search bar and one list, matching the Go menu.
It's active through `rofiStyle="style_clean"` in `~/.local/state/hyde/staterc`. To pick another
style, press **Win+Shift+A** (`style_clean` is in that list too).

Files: `.local/share/hyde/rofi/themes/style_clean.rasi` (and its preview in `rofi/assets/`).

### Slanted wallpaper picker (Win+Shift+W)

![Wallpaper picker](screenshots/wallpaper-picker.png)

`style-picker` shows wallpapers or themes as slanted cards, sized to the screen you're on.
Type to filter, use the arrow keys to move, and press Enter to apply.

- Win+Shift+W uses it through `.config/hyde/scripts/wallpaper.sh`. HyDE checks that folder before
  its own scripts, so no keybind changed. Only the picker call (`wallpaper -GS`) goes to the new
  picker; every other wallpaper command still runs HyDE's original script.
- `style-picker theme` opens the same picker for themes.
- Cards are drawn once by `.local/lib/style-picker/cards.py` and cached in `~/.cache/style-picker`.

### Neovim (LazyVim)

![LazyVim dashboard](screenshots/nvim-dashboard.png)

![Editing with the file explorer](screenshots/nvim-code.png)

![Space opens the key menu (which-key)](screenshots/nvim-whichkey.png)

`.config/nvim` is a [LazyVim](https://www.lazyvim.org) setup:

- **Dashboard** on start (find file, recent files, projects, config, extras).
- **Colorscheme follows the HyDE theme.** Catppuccin Mocha becomes `catppuccin-mocha`, Tokyo Night
  becomes `tokyonight`, Rosé Pine becomes `rose-pine`, and so on. It re-syncs whenever Neovim gets
  focus, and backgrounds are transparent so kitty's glass shows through
  (`lua/plugins/hyde-theme.lua`).
- **AI:** Claude Code through the `ai.claudecode` extra, plus any other CLI agent (Codex, Gemini,
  OpenCode...) through [sidekick.nvim](https://github.com/folke/sidekick.nvim) (`lua/plugins/ai.lua`).
- **Autocomplete:** blink.cmp with LSP. Language servers install themselves through Mason.
- **Extensions, like VSCodium:** run `:LazyExtras` to turn feature packs on or off, and `:Mason`
  for language servers. Enabled here: C/C++ (clangd), CMake, debugger (dap), Python, JSON, Markdown.

**Neovim keys.** Leader is **Space**. Press Space and wait: a menu lists every key.

| Keys | Action |
|---|---|
| Space Space / Space f f | Find files |
| Space f r | Recent files |
| Space / | Search text in the project (grep) |
| Space e / Ctrl+N | File explorer |
| Tab / Shift+Tab, Shift+H / Shift+L | Next / previous buffer (open file) |
| Space b d | Close buffer |
| Space - / Space \| | Split window below / right |
| Ctrl+H/J/K/L | Move between windows |
| Ctrl+/ / Space f t | Terminal |
| Esc Esc | Leave terminal mode |
| g d / g r / K | Go to definition / references / hover docs |
| Space c a / Space c r | Code action / rename |
| Space x x | Errors and warnings list |
| Space g g | Lazygit |
| Space u C | Pick a colorscheme |
| Space c m / Space l | Mason (language servers) / Lazy (plugins) |
| Enter / Ctrl+Space / Ctrl+N, Ctrl+P | Autocomplete: accept / open / move |
| Space a c | Toggle Claude Code |
| Space a s (in visual mode) | Send selection to Claude |
| Space a a / Space a d | Accept / deny Claude's diff |
| Space k k / Space k s | Toggle / pick another AI agent (sidekick) |
| Ctrl+. | Jump to the agent window |
| Space q q | Quit all |

### Glass notifications

![Glass notification](screenshots/notification.png)

Notifications (dunst) are dark and see-through with blur and a thin accent border, like the
terminals. The colors still follow the HyDE theme and wallpaper.

- Colors: `.config/hyde/wallbash/always/dunst.dcol` (overrides HyDE's template, so theme
  changes keep the glass look).
- Font: JetBrainsMono Nerd Font 10, set in `.config/hyde/config.toml` under `[notification]`.
  This also fixes HyDE's broken font size (`Cantarell Cantarell_SIZE`).
- Border and padding: `.config/dunst/dunst.conf`.
- Apply after editing: `hyde-shell wallbash dunst`.

### Logout menu

![Logout menu](screenshots/logout-menu.png)

The waybar power button opens wlogout style 2 (the 2x2 grid). Ctrl+Alt+Delete keeps HyDE's default.

### Terminal tools

| Tool | What it does |
|---|---|
| `fastfetch` | System info with the Arch logo |
| `btop` | System monitor, Catppuccin Mocha with a transparent background |
| `cava` | Music visualizer. The purple/blue gradient is pinned in `.config/hyde/wallbash/always/cava.dcol` so theme changes don't overwrite it |
| `rmpc` + `mpd` | Music player with album art. Music goes in `~/Music` |
| `cbonsai -l -i`, `asciiquarium`, `cmatrix -b -C blue`, `pipes.sh`, `tty-clock -c` | Terminal eye candy from the video |
| `yazi`, `lazygit`, `ani-cli`, `gammastep` | File manager, git UI, anime player, night light |

Full list with install commands and quit keys: [RICE-GUIDE.md](RICE-GUIDE.md).

## Keys added or changed

| Keys | Action |
|---|---|
| Win+Space | Go menu (new bind in `hyprland.lua`) |
| Win+A | App launcher, now `style_clean` (same key) |
| Win+Shift+W | Slanted wallpaper picker (same key) |
| Space a / Space k (in Neovim) | Claude Code / other AI agents |

## All desktop keys

Win is the Super key. Win+/ shows this list on screen.

**Apps and menus**

| Keys | Action |
|---|---|
| Win+Space | Go menu |
| Win+A | App launcher |
| Win+Q / Win+T | Terminal (kitty) |
| Win+Alt+T | Drop-down terminal |
| Win+E | File manager |
| Win+B | Browser |
| Win+R | Run menu |
| Win+Tab | Window switcher |
| Win+Shift+E | File finder |
| Win+Shift+V | Clipboard history |
| Win+, / Win+. | Emoji picker / glyph picker |
| Win+Shift+K | Calculator |
| Win+Shift+/ | Web search |
| Win+/ | Show keybindings |
| Ctrl+Shift+Esc | System monitor |
| Win+Shift+G / Win+Alt+G | Game launcher / game mode |

**Windows**

| Keys | Action |
|---|---|
| Win+C / Alt+F4 | Close window |
| Win+Alt+F4 | Kill window |
| Win+Arrows | Focus window |
| Win+Shift+Ctrl+Arrows | Move window |
| Win+Shift+Arrows | Resize window |
| Win+Z / Win+X (hold) | Move / resize with the mouse |
| Win+W / Win+V | Toggle floating |
| Win+J | Toggle split direction |
| Win+P | Pseudotile (also takes a partial screenshot: both are bound) |
| Win+Shift+F | Pin window |
| Win+G | Toggle group; Win+Ctrl+H / L switch inside the group |
| Shift+F11 | Fullscreen |
| Alt+Tab / Shift+Alt+Tab | Cycle windows |

**Workspaces**

| Keys | Action |
|---|---|
| Win+1 ... Win+0 | Go to workspace 1-10 |
| Win+Shift+1 ... 0 | Move window to workspace 1-10 |
| Win+Alt+1 ... 0 | Move window without following it |
| Win+Ctrl+Left / Right | Previous / next workspace |
| Win+Ctrl+Down | First empty workspace |
| Win+Ctrl+Alt+Left / Right | Move window to previous / next workspace |
| Win+S / Win+Shift+S | Scratchpad: show / send window there |
| Win+Mouse wheel | Scroll workspaces |

**Look and theme**

| Keys | Action |
|---|---|
| Win+Shift+W | Wallpaper picker |
| Win+Alt+Left / Right | Previous / next wallpaper |
| Win+Shift+T | Theme picker |
| Win+Alt+Up / Down | Next / previous Waybar layout |
| Win+Shift+A | Launcher style picker |
| Win+Shift+Y | Animations picker |
| Win+Shift+U | Lock screen layout picker |
| Win+Shift+R | Wallbash mode |
| Win+Ctrl+B | Hide Waybar |

**Screenshots and tools**

| Keys | Action |
|---|---|
| Print | Select an area, copy to clipboard |
| Win+P | Partial screenshot |
| Win+Ctrl+P | Freeze the screen, then snip |
| Win+Alt+P | Whole monitor |
| Win+Shift+P | Color picker |
| Win+Ctrl+S | OCR (copy text from the screen) |
| Win+K | Switch keyboard layout |

**Sound and session**

| Keys | Action |
|---|---|
| F10 / F11 / F12 | Mute / volume down / volume up |
| Win+Ctrl+M | Mute the focused app |
| Win+L | Lock |
| Ctrl+Alt+Delete | Logout menu |
| Win+M / Win+Delete | Exit Hyprland |

## Rollback

- Theme: `hyde-shell theme.switch -s "Rosé Pine"`
- Launcher style: Win+Shift+A, then pick any other style
- Wallpaper picker: delete `~/.config/hyde/scripts/wallpaper.sh`
- Go menu key: remove the `go-menu` line from `~/.config/hypr/hyprland.lua`
- Notifications: delete `~/.config/hyde/wallbash/always/dunst.dcol`, then run `hyde-shell wallbash dunst`
