-- ~/.config/nvim/lua/plugins/treesitter.lua
return {
  "nvim-treesitter/nvim-treesitter",
  lazy = false,
  build = ":TSUpdate",
  opts = {
    ensure_installed = { 
      "c", "lua", "vim", "vimdoc", "query", "markdown" 
    },
    highlight = {
      enable = true,
    },
    indent = {
      enable = true,
    },
  },
  config = function(_, opts)
    local status, ts_configs = pcall(require, "nvim-treesitter.configs")
    if not status then
        return
    end
    ts_configs.setup(opts)
  end,
}
