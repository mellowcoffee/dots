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

      local pick = require("mini.pick")
      local extra = require("mini.extra")
      pick.setup({
        window = {
          config = {
            border = "single"
          }
        }
      })
      extra.setup()

      local function colorschemes()
        local init = vim.g.colors_name
        local shown = nil
        local timer = vim.uv.new_timer()
        local stop = function()
          if timer:is_closing() then return end
          timer:stop()
          timer:close()
        end

        vim.api.nvim_create_autocmd("User", { pattern = "MiniPickStop", once = true, callback = stop })

        timer:start(0, 50, vim.schedule_wrap(function()
          local matches = pick.get_picker_matches()
          local current = matches and matches.current
          if current ~= nil and current ~= shown then
            shown = current
            pcall(vim.cmd.colorscheme, current)
            vim.cmd("redraw")
          end
        end))

        local h, w = math.floor(vim.o.lines * 0.4), math.floor(vim.o.columns * 0.25)
        local chosen = extra.pickers.colorschemes(nil, {
          window = {
            config = {
              relative = "editor",
              height = h,
              width = w,
              row = math.floor(0.5 * (vim.o.lines - h)),
              col = vim.o.columns - w - 1,
            },
          },
        })

        stop()
        if chosen == nil and init ~= nil then pcall(vim.cmd.colorscheme, init) end
      end

      local function registry()
        local names = vim.tbl_keys(pick.registry)
        table.sort(names)
        local chosen = pick.start({ source = { items = names, name = "Pickers", choose = function() end } })
        if chosen ~= nil then pick.registry[chosen]() end
      end

      local maps = {
        ["<leader>fp"] = { registry, "Find picker" },
        ["<leader>ff"] = { pick.builtin.files, "Find files" },
        ["<leader>fg"] = { pick.builtin.grep_live, "Live grep" },
        ["<leader>fb"] = { pick.builtin.buffers, "Find buffers" },
        ["<leader>fh"] = { pick.builtin.help, "Help tags" },
        ["<leader><leader>"] = { pick.builtin.resume, "Show last picker" },
        ["<leader>fc"] = {
          function() pick.builtin.files(nil, { source = { cwd = vim.fn.stdpath("config") } }) end,
          "Find config files",
        },
        ["<leader>fd"] = { function() extra.pickers.diagnostic({ scope = "all" }) end, "Diagnostics" },
        ["<leader>fs"] = { function() extra.pickers.buf_lines({ scope = "current" }) end, "Search buffer lines" },
        ["<leader>fm"] = { function() extra.pickers.marks({ scope = "all" }) end, "Find marks" },
        ["<leader>fl"] = { function() extra.pickers.lsp({ scope = "document_symbol" }) end, "Find LSP symbols" },
        ["<leader>fr"] = { function() extra.pickers.lsp({ scope = "references" }) end, "Goto references" },
        ["<leader>fj"] = { function() extra.pickers.list({ scope = "jump" }) end, "Jumplist" },
        ["<leader>ft"] = { colorschemes, "Change theme" },      }

      for lhs, rhs in pairs(maps) do
        vim.keymap.set("n", lhs, rhs[1], { desc = rhs[2] })
      end

      require("mini.clue").setup({
        triggers = {
          { mode = { 'n', 'x' }, keys = '<Leader>' },
          { mode = { 'n', 'x' }, keys = '<Localleader>' },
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
