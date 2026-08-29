-- ============================================================
--  快捷键绑定
--  <leader> = 空格键
-- ============================================================
-- ============================================================
--  快捷键绑定
--  <leader> = 空格键
-- ============================================================

local map = vim.keymap.set
local opts = { noremap = true, silent = true }

-- 设置 leader 键
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- ---------- 通用 ----------
-- 取消高亮
map("n", "<Esc>", "<cmd>nohlsearch<CR>", opts)

-- 窗口导航
map("n", "<C-h>", "<C-w>h", opts)
map("n", "<C-j>", "<C-w>j", opts)
map("n", "<C-k>", "<C-w>k", opts)
map("n", "<C-l>", "<C-w>l", opts)

-- 保持选中状态的缩进
map("v", "<", "<gv", opts)
map("v", ">", ">gv", opts)

-- 上下移动选中行
map("v", "J", ":m '>+1<CR>gv=gv", opts)
map("v", "K", ":m '<-2<CR>gv=gv", opts)

-- ---------- 补全 ----------
-- 使用 <Tab> / <S-Tab> 在补全列表中导航
-- （具体实现在 plugins.lua 的 nvim-cmp 配置中）

-- ---------- LSP 快捷键 ----------
-- 这些快捷键会在 LSP 附着到缓冲区时自动注册
-- （具体实现在 plugins.lua 的 lspconfig 配置中）

-- ---------- 编译 & 运行 ----------
-- <leader>cb : 编译当前 C++ 文件
map("n", "<leader>cb", function()
  local file = vim.fn.expand("%")
  local out = vim.fn.expand("%:r") .. ".exe"
  local cmd = string.format("g++ -std=c++17 -Wall -Wextra -g -o %s %s", out, file)
  vim.cmd("belowright split | terminal " .. cmd)
end, { desc = "编译 C++ 文件 (GCC)" })

-- <leader>cr : 编译并运行当前 C++ 文件
map("n", "<leader>cr", function()
  local file = vim.fn.expand("%")
  local out = vim.fn.expand("%:r") .. ".exe"
  local cmd = string.format("g++ -std=c++17 -Wall -Wextra -g -o %s %s && %s", out, file, out)
  -- 在下方终端中编译并运行
  vim.cmd("belowright split | terminal " .. cmd)
end, { desc = "编译并运行 C++ 文件" })

-- <leader>cR : 编译并运行（带用户输入）
map("n", "<leader>cR", function()
  local file = vim.fn.expand("%")
  local out = vim.fn.expand("%:r") .. ".exe"
  -- 使用 powershell 的 pause 在运行结束后等待用户按键
  local cmd = string.format(
    'g++ -std=c++17 -Wall -Wextra -g -o %s %s ; if ($?) { %s } ; Write-Host "`n按任意键关闭..." ; $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")',
    out, file, out
  )
  vim.cmd("belowright 12split | terminal pwsh -NoLogo -Command " .. cmd)
end, { desc = "编译并运行（保留窗口）" })

-- ---------- CMake 构建 ----------
-- <leader>cm : CMake 配置
map("n", "<leader>cm", function()
  local cmd = "cmake -B build -DCMAKE_EXPORT_COMPILE_COMMANDS=ON -DCMAKE_BUILD_TYPE=Debug"
  vim.cmd("belowright split | terminal " .. cmd)
end, { desc = "CMake 配置" })

-- <leader>cB : CMake 构建
map("n", "<leader>cB", function()
  local cmd = "cmake --build build -j$(nproc)"
  vim.cmd("belowright split | terminal " .. cmd)
end, { desc = "CMake 构建" })

-- <leader>cX : CMake 构建并运行（需输入 target 名）
map("n", "<leader>cX", function()
  local target = vim.fn.input("Target: ", "", "file")
  if target == "" then
    return
  end
  local cmd = string.format("cmake --build build -j$(nproc) && ./build/%s", target)
  vim.cmd("belowright split | terminal " .. cmd)
end, { desc = "CMake 构建并运行" })

-- ---------- 文件操作 ----------
-- <leader>w : 保存
map("n", "<leader>w", "<cmd>w<CR>", { desc = "保存文件" })

-- <leader>q : 退出
map("n", "<leader>q", "<cmd>q<CR>", { desc = "退出" })

-- ---------- 终端模式 ----------
-- <Esc> 退出终端模式
map("t", "<Esc>", "<C-\\><C-n>", opts)
