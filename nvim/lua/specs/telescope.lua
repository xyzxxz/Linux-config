-- ============================================================
--  Telescope: 模糊查找文件、全文搜索
-- ============================================================

return {
  "nvim-telescope/telescope.nvim",
  tag = "0.1.8",
  dependencies = { "nvim-lua/plenary.nvim" },
  keys = {
    { "<leader>ff", "<cmd>Telescope find_files<CR>",  desc = "查找文件" },
    { "<leader>fg", "<cmd>Telescope live_grep<CR>",   desc = "全文搜索" },
    { "<leader>fb", "<cmd>Telescope buffers<CR>",     desc = "缓冲区列表" },
    { "<leader>fh", "<cmd>Telescope help_tags<CR>",   desc = "帮助" },
  },
  config = function()
    require("telescope").setup({
      defaults = {
        layout_strategy = "horizontal",
        layout_config = { prompt_position = "top" },
        sorting_strategy = "ascending",
      },
    })
  end,
}
