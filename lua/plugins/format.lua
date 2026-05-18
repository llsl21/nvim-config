-- ~/.config/nvim/lua/plugins/format.lua
return {
  {
    "stevearc/conform.nvim",
    event = "BufWritePre", -- 保存直前に読み込む（速い）
    config = function()
      require("conform").setup {
        -- 拡張子ごとのフォーマッタ
        formatters_by_ft = {
          lua = { "stylua" },
          javascript = { "prettier" },
          typescript = { "prettier" },
          javascriptreact = { "prettier" },
          typescriptreact = { "prettier" },
          json = { "prettier" },
          css = { "prettier" },
          scss = { "prettier" },
          html = { "prettier" },
          markdown = { "prettier" },
          yaml = { "prettier" },
          -- 例: go = { "gofmt", "goimports" },
          -- 例: python = { "ruff_format" }, -- or "black"
        },

        -- 保存時に自動整形
        format_on_save = function(bufnr)
          -- 大きなファイルなど条件付けしたい場合はここで制御
          return { timeout_ms = 1500, lsp_fallback = true }
        end,
      }

      -- 手動トリガー（:Format で実行できると便利）
      vim.api.nvim_create_user_command("Format", function()
        require("conform").format { async = true, lsp_fallback = true }
      end, {})
    end,
  },
}
