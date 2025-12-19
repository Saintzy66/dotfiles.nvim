-- ~/.config/nvim/lua/plugins/todo-comments.lua 

return {
  "folke/todo-comments.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  opts = {
    -- Basic configuration
    signs = true, -- show icons in the signs column
    keywords = {
      FIX = { icon = " ", color = "error", alt = { "FIXME", "BUG", "FIXIT", "ISSUE" } },
      TODO = { icon = " ", color = "info" },
      HACK = { icon = " ", color = "warning" },
      WARN = { icon = " ", color = "warning", alt = { "WARNING", "XXX" } },
      PERF = { icon = " ", alt = { "OPTIM", "PERFORMANCE", "OPTIMIZE" } },
      NOTE = { icon = " ", color = "hint", alt = { "INFO" } },
    },
    highlight = {
      multiline = true, -- enable multiline todo comments
      before = "", -- "fg" or "bg" or empty
      keyword = "wide", -- "fg", "bg", "wide" (wide highlight)
      after = "fg", -- "fg" or "bg" or empty
      pattern = [[.*<(KEYWORDS)\s*:]], -- pattern used for highlighting
      comments_only = true, -- only highlight inside comments
    },
  },
  config = function(_, opts)
    require("todo-comments").setup(opts)

    -- Keymaps to jump between todos
    vim.keymap.set("n", "]t", function() require("todo-comments").jump_next() end, { desc = "Next todo comment" })
    vim.keymap.set("n", "[t", function() require("todo-comments").jump_prev() end, { desc = "Previous todo comment" })
    -- Command to show all todos in a list
    vim.keymap.set("n", "<leader>xt", "<cmd>TodoQuickFix<cr>", { desc = "Todo QuickFix List" })
  end,
}
