-- ============================================================
--  插件管理器入口
--  文件，每个文件 return 一个或多个插件配置表。
-- ============================================================
-- 安装 lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- 自动加载 lua/specs/ 下所有插件文件
require("lazy").setup({
  { import = "specs" },
})
