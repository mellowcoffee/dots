return {
  {
    "R-nvim/R.nvim",
    ft = "r",
    opts = {
      -- R_app = "radian",
      R_app = "R",
      R_cmd = "R",
      R_args = { "--quiet", "--no-save" },
      hook = {
        after_config = function()
          vim.api.nvim_buf_set_keymap(0, "n", "<leader>rf", "<Plug>RStart", {})
        end,
        on_filetype = function()
          vim.keymap.set("n", "<CR>", "<Plug>RDSendLine", { buffer = 0 })
          vim.keymap.set("v", "<CR>", "<Plug>RSendSelection", { buffer = 0 })
        end,
      },

    },
  },
}
