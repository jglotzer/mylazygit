return {
  "olimorris/codecompanion.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
    -- "nvim-treesitter/nvim-treesitter",
  },
  opts = {
    adapters = {
      http = {
        deepseek = function()
          return require("codecompanion.adapters").extend("deepseek", {
            schema = {
              model = {
                default = "deepseek-v4-flash", -- swap to "deepseek-v4-pro" if needed
              },
            },
          })
        end,
      },
    },
    display = {
      action_palette = {
        provider = "fzf_lua", -- or "telescope"
      },
    },
    interactions = {
      chat = { adapter = "deepseek" },
      inline = { adapter = "deepseek" },
    },
  },
  keys = {
    { "<leader>ai", ":CodeCompanion<cr>", mode = { "n", "v" }, desc = "Inline AI prompt" },
    { "<leader>aa", ":CodeCompanionActions<cr>", mode = { "n", "v" }, desc = "AI action palette" },
    { "<leader>ac", ":CodeCompanionChat Toggle<cr>", mode = { "n", "v" }, desc = "Toggle AI chat" },
    { "<leader>at", ":CodeCompanionChat Write pytest unit tests for this code (use pytest fixtures and assertions, not doctests). Test names should begin with 'test_deepseek_'<cr>", mode = "v", desc = "AI: Write pytest tests" },
  },
}
