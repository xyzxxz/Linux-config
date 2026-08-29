-- ============================================================
--  CMake 支持: LSP + 构建集成
--  neocmakelsp: CMakeLists.txt 补全/诊断
-- ============================================================

return {
  "neocmakelsp/neocmakelsp",
  dependencies = {
    "williamboman/mason.nvim",
    "hrsh7th/cmp-nvim-lsp",
  },
  config = function()
    local capabilities = require("cmp_nvim_lsp").default_capabilities()

    vim.lsp.config["neocmake"] = {
      cmd = { "neocmakelsp", "stdio" },
      capabilities = capabilities,
      root_markers = { "CMakeLists.txt", ".git" },
      filetypes = { "cmake" },
    }

    vim.lsp.enable("neocmake")
  end,
}
