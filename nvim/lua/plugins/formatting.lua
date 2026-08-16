return {
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        rust = { "rustfmt", lsp_format = "fallback" },
        css = { "prettier" },
        html = { "prettier" },
      },
    },
    config = function()
      vim.keymap.set({ "n", "v" }, "<leader>c", function()
        require("conform").format({ lsp_fallback = true, async = true, timeout_ms = 500 })
      end, { desc = "Format file or range" })
    end
  },
}
