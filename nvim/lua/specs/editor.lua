-- ============================================================
--  编辑增强: 自动括号配对 + 注释
-- ============================================================

return {
  -- 自动括号配对
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    config = function()
      require("nvim-autopairs").setup()
    end,
  },

  -- 增强注释
  {
    "numToStr/Comment.nvim",
    keys = {
      { "gc", mode = { "n", "v" }, desc = "切换注释" },
      { "gb", mode = { "n", "v" }, desc = "块注释" },
    },
    config = function()
      require("Comment").setup()
    end,
  },
}
