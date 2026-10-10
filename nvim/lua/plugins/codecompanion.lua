return {
  "olimorris/codecompanion.nvim",
  keys = {
    { "<Leader>aa", "<cmd>CodeCompanionActions<cr>", mode = { "n", "v" }, desc = "CodeCompanion actions" },
    { "<Leader>ac", "<cmd>CodeCompanionChat Toggle<cr>", mode = { "n", "v" }, desc = "CodeCompanion chat" },
    { "<Leader>ad", "<cmd>CodeCompanionChat Add<cr>", mode = "v", desc = "Añadir selección al chat" },
  },
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-treesitter/nvim-treesitter",
  },
  opts = {
    adapters = {
      http = {
        lmstudio = function()
          return require("codecompanion.adapters").extend("openai_compatible", {
            name = "lmstudio",
            formatted_name = "LM Studio",
            env = {
              url = "http://127.0.0.1:1234",
              api_key = "lm-studio", -- cualquier valor
            },
            schema = {
              model = { default = "qwen/qwen3.5-9b" },
            },
          })
        end,
      },
    },
    strategies = {
      chat = { adapter = "lmstudio" },
      inline = { adapter = "lmstudio" },
    },
  },
}
