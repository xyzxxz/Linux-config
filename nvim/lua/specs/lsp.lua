-- ============================================================
--  LSP 配置: clangd (C++)
--  使用 Neovim 0.11+ 内置 vim.lsp.config API
--  Mason 自动安装语言服务器
-- ============================================================

return {
  "williamboman/mason.nvim",
  dependencies = {
    "hrsh7th/cmp-nvim-lsp", -- 提供 default_capabilities()
  },
  config = function()
    -- Mason 安装 clangd
    require("mason").setup({
      ensure_installed = { "clangd", "neocmakelsp"},
    })

    -- LSP 附着时自动注册快捷键
    vim.api.nvim_create_autocmd("LspAttach", {
      group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true }),
      callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        if not client then
          return
        end

        local map = function(keys, func, desc)
          vim.keymap.set("n", keys, func, { buffer = args.buf, desc = desc })
        end

        map("gd", vim.lsp.buf.definition, "跳转到定义")
        map("gD", vim.lsp.buf.declaration, "跳转到声明")
        map("gr", vim.lsp.buf.references, "查看引用")
        map("gi", vim.lsp.buf.implementation, "查看实现")
        map("K", vim.lsp.buf.hover, "悬浮文档")
        map("<C-k>", vim.lsp.buf.signature_help, "签名帮助")
        map("<leader>rn", vim.lsp.buf.rename, "重命名")
        map("<leader>ca", vim.lsp.buf.code_action, "代码操作")
        map("<leader>f", function()
          vim.lsp.buf.format({ async = true })
        end, "格式化")
        map("<leader>e", vim.diagnostic.open_float, "诊断详情")
        map("[d", vim.diagnostic.goto_prev, "上一个诊断")
        map("]d", vim.diagnostic.goto_next, "下一个诊断")
      end,
    })

    -- 使用 vim.lsp.config 配置 clangd（Neovim 0.11+）
    local capabilities = require("cmp_nvim_lsp").default_capabilities()

    vim.lsp.config["clangd"] = {
      cmd = {
        "clangd",
        "--background-index",
        "--clang-tidy",
        "--header-insertion=iwyu",
        "--completion-style=detailed",
        "--function-arg-placeholders=true",
        "--fallback-style=llvm",
      },
      capabilities = capabilities,
      root_markers = { "compile_commands.json", "compile_flags.txt", ".git" },
    }

    vim.lsp.enable("clangd")

    -- 诊断显示配置
    vim.diagnostic.config({
      virtual_text = true,
      signs = true,
      underline = true,
      update_in_insert = false,
      severity_sort = true,
    })
  end,
}
