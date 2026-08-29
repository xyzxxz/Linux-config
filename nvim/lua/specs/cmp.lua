-- ============================================================
--  代码补全引擎: nvim-cmp
--  补全源: LSP / 路径 / 缓冲区 / 代码片段
-- ============================================================

return {
  "hrsh7th/nvim-cmp",
  lazy = false,                  -- cmp-nvim-lsp 依赖它，必须立即加载
  dependencies = {
    "hrsh7th/cmp-nvim-lsp",     -- LSP 补全
    "hrsh7th/cmp-path",         -- 路径补全
    "hrsh7th/cmp-buffer",       -- 缓冲区补全
    "L3MON4D3/LuaSnip",         -- 代码片段引擎
    "saadparwaiz1/cmp_luasnip", -- 片段补全源
    "rafamadriz/friendly-snippets", -- 预置代码片段
  },
  config = function()
    local cmp = require("cmp")
    local luasnip = require("luasnip")

    require("luasnip.loaders.from_vscode").lazy_load()

    cmp.setup({
      snippet = {
        expand = function(args)
          luasnip.lsp_expand(args.body)
        end,
      },

      mapping = cmp.mapping.preset.insert({
        ["<Tab>"] = cmp.mapping.select_next_item({ behavior = cmp.SelectBehavior.Select }),
        ["<S-Tab>"] = cmp.mapping.select_prev_item({ behavior = cmp.SelectBehavior.Select }),
        ["<CR>"] = cmp.mapping.confirm({ select = true }),
        ["<C-e>"] = cmp.mapping.abort(),
        ["<C-d>"] = cmp.mapping.scroll_docs(4),
        ["<C-u>"] = cmp.mapping.scroll_docs(-4),
        ["<C-Space>"] = cmp.mapping.complete(),
      }),

      sources = cmp.config.sources({
        { name = "nvim_lsp" },
        { name = "luasnip" },
        { name = "path" },
        { name = "buffer" },
      }),

      window = {
        completion = cmp.config.window.bordered(),
        documentation = cmp.config.window.bordered(),
      },

      formatting = {
        format = function(entry, vim_item)
          local icons = {
            nvim_lsp = "λ",
            luasnip = "⋗",
            buffer = "Ω",
            path = "🖫",
          }
          vim_item.kind = string.format(
            "%s %s",
            icons[entry.source.name] or "?",
            vim_item.kind
          )
          vim_item.menu = ({
            nvim_lsp = "[LSP]",
            luasnip = "[Snippet]",
            buffer = "[Buffer]",
            path = "[Path]",
          })[entry.source.name] or ""
          return vim_item
        end,
      },

      experimental = {
        ghost_text = true,
      },
    })

    -- 命令行模式补全
    cmp.setup.cmdline({ "/", "?" }, {
      mapping = cmp.mapping.preset.cmdline(),
      sources = { { name = "buffer" } },
    })

    cmp.setup.cmdline(":", {
      mapping = cmp.mapping.preset.cmdline(),
      sources = cmp.config.sources(
        { { name = "path" } },
        { { name = "cmdline" } }
      ),
    })
  end,
}
