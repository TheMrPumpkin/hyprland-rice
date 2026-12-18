-- AI in Neovim
--   <leader>a...  Claude Code (LazyVim extra ai.claudecode, enabled in config/lazy.lua)
--   <leader>k...  sidekick.nvim: any AI CLI agent (claude, codex, gemini, opencode, ...)
-- sidekick's default LazyVim keys also use <leader>a, so they live on <leader>k here.
return {
  {
    "folke/sidekick.nvim",
    opts = {},
    -- stylua: ignore
    keys = {
      { "<leader>k", "", desc = "+agents (sidekick)", mode = { "n", "v" } },
      { "<c-.>", function() require("sidekick.cli").focus() end, desc = "Sidekick Focus", mode = { "n", "t", "i", "x" } },
      { "<leader>kk", function() require("sidekick.cli").toggle() end, desc = "Toggle agent CLI" },
      { "<leader>ks", function() require("sidekick.cli").select({ filter = { installed = true } }) end, desc = "Select agent" },
      { "<leader>kd", function() require("sidekick.cli").close() end, desc = "Detach agent session" },
      { "<leader>kt", function() require("sidekick.cli").send({ msg = "{this}" }) end, mode = { "x", "n" }, desc = "Send this" },
      { "<leader>kf", function() require("sidekick.cli").send({ msg = "{file}" }) end, desc = "Send file" },
      { "<leader>kv", function() require("sidekick.cli").send({ msg = "{selection}" }) end, mode = { "x" }, desc = "Send selection" },
      { "<leader>kp", function() require("sidekick.cli").prompt() end, mode = { "n", "x" }, desc = "Pick a prompt" },
    },
  },
}
