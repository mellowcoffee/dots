return {
  {
    "R-nvim/R.nvim",
    ft = "r",
    opts = {
      -- R_app = "radian",
      R_app = "R",
      R_cmd = "R",
      R_args = {},
      hook = {
        after_config = function()
          vim.api.nvim_buf_set_keymap(0, "n", "<leader>rf", "<Plug>RStart", {})
        end,
      },
    },
  },
}
