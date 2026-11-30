-- ┌─────────┐
-- │ Options │
-- └─────────┘

-- Set the colorscheme global, which is applied in `99_lazy.lua`
vim.g.colorscheme = "kanso-mist"

-- Leader key ========================================================
vim.g.mapleader = " "       -- Set the leader key to <space>
vim.g.maplocalleader = "\\" -- Set local leader to \

-- System clipboard ==================================================
vim.schedule(function()
  vim.opt.clipboard:append({ "unnamedplus" })
end)

-- Indentation =======================================================
vim.opt.autoindent = true -- Automatically indent new lines
vim.opt.expandtab = true  -- Use spaces instead of hard tabs
vim.opt.shiftwidth = 4    -- 4-wide tabs
vim.opt.softtabstop = 4
vim.opt.shiftround = true
vim.opt.wrap = false      -- Disable soft wrapping

-- UI elements =======================================================
vim.opt.scrolloff = 2         -- Keep 2 lines of buffer at the screen's edge
vim.opt.showmode = true       -- Show editing mode
vim.opt.laststatus = 2        -- Show statusline
vim.opt.showcmd = true        -- Display partial commands
vim.opt.guicursor = "n:block,i:ver20,v:block" -- Cursor
vim.opt.number = true         -- Row numbers
vim.opt.relativenumber = true -- Relative row numbers
vim.opt.cursorline = true     -- Highlight the line your cursor is on
vim.opt.showmatch = true      -- Highlight matching parenthesis
vim.opt.signcolumn = "number" -- Put signs (i.e. diagnostics) in the number column
vim.opt.winborder = "solid"   -- Solid, non-rounded window borders

-- Search & edit =====================================================
vim.opt.backspace = { "indent", "eol", "start" } -- Intuitive backspace behavior
vim.opt.hlsearch = false      -- Don't highlight results when searching with `/ or ?`
vim.opt.ignorecase = true     -- Non-case sensitive searches
vim.opt.smartcase = true      -- Searches are only case sensitive if you use capital letters
vim.opt.undofile = true       -- Enable undofile, to persist undo history across sessions
vim.opt.virtualedit = "block" -- Visual block mode can move over empty space

-- Terminal & rendering ==============================================
vim.opt.ttyfast = true       -- Performance optimizations
vim.opt.termguicolors = true -- Full color-set
vim.opt.background = "dark"  -- Dark background
vim.opt.mouse = "a"          -- Enable mouse

-- Whitespace rendering ==============================================
vim.opt.list = true -- Display virtual text for some whitespace characters
vim.opt.listchars = { -- List of whitespace characters
  tab = "→ ",
  extends = "›",
  precedes = "‹",
  nbsp = "␣",
}

-- Language specifics =================================================
vim.g.python3_host_prog = vim.fn.expand("~/.local/share/nvim/molten-venv/bin/python")
