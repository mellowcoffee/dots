-- Plugins for navigating a buffer or the filesystem
return {
  -- Label-based motion
  {
    "folke/flash.nvim",
    -- event = "BufReadPost",
    opts = {
      modes = { char = { enabled = false } },
    },
    config = function(_, opts)
      vim.keymap.set({ "n", "x", "o" }, "<leader>s", function() require("flash").jump() end, { desc = "Flash" })
      require("flash").setup(opts)
    end
  },

  -- File explorer
  {
    "stevearc/oil.nvim",
    lazy = false,
    dependencies = { { "nvim-mini/mini.icons", opts = {} } },
    opts = {
      cmd = "Oil",
      default_file_explorer = true,
      skip_confirm_for_simple_edits = true,
      constrain_cursor = "name",
      delete_to_trash = true,
      watch_for_changes = true,
      columns = { "permissions", "size", "mtime", "icon" },
      float = { border = "single" },
      keymaps_help = { border = "single" },
      view_options = { show_hidden = true },
    },
    config = function(_, opts)
      vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open Oil" })
      require("oil").setup(opts)
    end
  },
}
