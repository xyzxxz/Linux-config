-- ============================================================
--  基础编辑器选项
-- ============================================================

-- 行号
vim.opt.number = true
vim.opt.relativenumber = true

-- 缩进（C++ 风格: 4 空格）
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = true
vim.opt.smartindent = true

-- 搜索
vim.opt.hlsearch = true
vim.opt.incsearch = true
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- 界面
vim.opt.termguicolors = true
vim.opt.signcolumn = "yes"
vim.opt.cursorline = true
vim.opt.scrolloff = 8
vim.opt.showmode = false
vim.opt.splitbelow = true
vim.opt.splitright = true

-- 编码
vim.opt.encoding = "utf-8"
vim.opt.fileencoding = "utf-8"

-- 剪贴板
vim.opt.clipboard = "unnamedplus"

-- 回退撤销
vim.opt.undofile = true

-- 自动读取外部变化
vim.opt.autoread = true

-- 命令补全增强
vim.opt.wildmenu = true
