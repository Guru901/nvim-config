return {
  "stevearc/conform.nvim",
  event = { "BufWritePre" },

  opts = {
    format_on_save = function(bufnr)
      -- Disable autoformat for certain filetypes if needed
      local disable_filetypes = {}
      if disable_filetypes[vim.bo[bufnr].filetype] then
        return
      end

      return {
        timeout_ms = 1000,
        lsp_fallback = true,
      }
    end,

    formatters_by_ft = {
      lua = { "stylua" },

      javascript = { "prettier" },
      typescript = { "prettier" },
      javascriptreact = { "prettier" },
      typescriptreact = { "prettier" },

      rust = { "rustfmt" },

      json = { "prettier" },
      html = { "prettier" },
      css = { "prettier" },

      -- add more if needed
    },
  },
}
