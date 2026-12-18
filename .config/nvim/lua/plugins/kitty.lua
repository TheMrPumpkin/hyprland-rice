-- Kitty terminal integration: scrollback browsing + terminal keymaps
return {
  -- Press ctrl+shift+h inside kitty to browse terminal scrollback in Neovim
  {
    "mikesmithgh/kitty-scrollback.nvim",
    lazy = true,
    cmd = {
      "KittyScrollbackGenerateKittens",
      "KittyScrollbackCheckHealth",
      "KittyScrollbackGenerateCommandLineEditing",
    },
    event = "User KittyScrollbackLaunch",
    config = function()
      require("kitty-scrollback").setup()
    end,
  },
}
