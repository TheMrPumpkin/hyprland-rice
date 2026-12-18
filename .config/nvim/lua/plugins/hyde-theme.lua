-- Colorscheme follows the HyDE theme (Super+Shift+T / style-picker theme).
-- The theme name is read from ~/.local/state/hyde/staterc at startup and every time
-- Neovim gets focus again, so switching the desktop theme also switches Neovim.
-- Backgrounds are cleared so kitty's glass (blur + transparency) shows through.

local map = {
  ["Catppuccin Mocha"] = "catppuccin-mocha",
  ["Catppuccin Latte"] = "catppuccin-latte",
  ["Tokyo Night"] = "tokyonight-night",
  ["Synth Wave"] = "tokyonight-storm",
  ["Edge Runner"] = "tokyonight-moon",
  ["Rosé Pine"] = "rose-pine",
  ["Material Sakura"] = "rose-pine-moon",
  ["Gruvbox Retro"] = "gruvbox",
  ["Decay Green"] = "gruvbox",
  ["Nordic Blue"] = "nordfox",
  ["Frosted Glass"] = "nordfox",
  ["Graphite Mono"] = "carbonfox",
}
local fallback = "catppuccin-mocha"

local function hyde_theme()
  local state = (vim.env.XDG_STATE_HOME or (vim.env.HOME .. "/.local/state")) .. "/hyde/staterc"
  local f = io.open(state, "r")
  if not f then
    return nil
  end
  local name
  for line in f:lines() do
    name = line:match('^HYDE_THEME="(.*)"') or name
  end
  f:close()
  return name
end

local function scheme()
  return map[hyde_theme() or ""] or fallback
end

-- clear backgrounds after any colorscheme loads
local clear = {
  "Normal", "NormalNC", "NormalFloat", "FloatBorder", "SignColumn", "LineNr", "CursorLineNr",
  "EndOfBuffer", "FoldColumn", "StatusLine", "StatusLineNC", "TabLine", "TabLineFill",
  "WinSeparator", "SnacksDashboardNormal", "SnacksNormal", "SnacksPicker", "SnacksPickerBorder",
  "NeoTreeNormal", "NeoTreeNormalNC", "WhichKeyNormal", "Pmenu",
}
vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("hyde_glass", { clear = true }),
  callback = function()
    for _, g in ipairs(clear) do
      local ok, hl = pcall(vim.api.nvim_get_hl, 0, { name = g, link = false })
      if ok then
        hl.bg = nil
        hl.ctermbg = nil
        vim.api.nvim_set_hl(0, g, hl)
      end
    end
  end,
})

-- re-sync when Neovim regains focus (after a desktop theme switch)
vim.api.nvim_create_autocmd("FocusGained", {
  group = vim.api.nvim_create_augroup("hyde_theme_sync", { clear = true }),
  callback = function()
    local want = scheme()
    if vim.g.colors_name ~= want then
      pcall(vim.cmd.colorscheme, want)
    end
  end,
})

return {
  { "catppuccin/nvim", name = "catppuccin", lazy = true, priority = 1000 },
  { "folke/tokyonight.nvim", lazy = true, priority = 1000 },
  { "rose-pine/neovim", name = "rose-pine", lazy = true, priority = 1000 },
  { "ellisonleao/gruvbox.nvim", lazy = true, priority = 1000 },
  { "EdenEast/nightfox.nvim", lazy = true, priority = 1000 },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = function()
        vim.cmd.colorscheme(scheme())
      end,
    },
  },
}
