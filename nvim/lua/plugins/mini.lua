-- mini.nvim
return {
  {
    "echasnovski/mini.nvim",
    version = "*",
    event = "WinEnter",
    config = function()
      require("mini.pairs").setup()
      require("mini.surround").setup()
      require("mini.align").setup()
      require("mini.files").setup()
      require("mini.pick").setup()
      require("mini.clue").setup({
        triggers = {
          { mode = { 'n', 'x' }, keys = '<Leader>' },
          { mode = 'n', keys = '[' },
          { mode = 'n', keys = ']' },
          { mode = 'i', keys = '<C-x>' },
          { mode = { 'n', 'x' }, keys = 'g' },
          { mode = { 'n', 'x' }, keys = "'" },
          { mode = { 'n', 'x' }, keys = '`' },
          { mode = { 'n', 'x' }, keys = '"' },
          { mode = { 'i', 'c' }, keys = '<C-r>' },
          { mode = 'n', keys = '<C-w>' },
          { mode = { 'n', 'x' }, keys = 'z' },
        },
        clues = {
          require("mini.clue").gen_clues.square_brackets(),
          require("mini.clue").gen_clues.builtin_completion(),
          require("mini.clue").gen_clues.g(),
          require("mini.clue").gen_clues.marks(),
          require("mini.clue").gen_clues.registers(),
          require("mini.clue").gen_clues.windows(),
          require("mini.clue").gen_clues.z(),
          { mode = { 'n', 'x' }, keys = '<Leader>f', desc = "+Pickers" },
        },
        window = {
          delay = 300,
          config = {
            width = "auto",
            border = "single"
          }
        }
      })

      vim.api.nvim_create_autocmd('User', {
        pattern = 'MiniFilesWindowOpen',
        callback = function(args)
          local win_id = args.data.win_id

          -- vim.wo[win_id].winblend = 50
          local config = vim.api.nvim_win_get_config(win_id)
          config.border = "single"
          vim.api.nvim_win_set_config(win_id, config)
        end,
      })
    end,
  },
}
