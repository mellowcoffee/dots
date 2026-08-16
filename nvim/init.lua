-- ┌──────────┐
-- │ init.lua │
-- └──────────┘
-- This is the entry point for the entire config

-- Enable the experimental Lua module loader, purportedly improving startup time. (I haven't tested it myself.)
vim.loader.enable()


-- Automatically load each lua file from /lua/config/ in alphabetical order.
local dir = vim.fn.stdpath("config") .. "/lua/config"
local mods = vim.iter(vim.fs.dir(dir))
  :filter(function(name, kind) return kind == "file" and name:match("%.lua$") end)
  :map(function(name) return "config." .. name:sub(1, -5) end)
  :totable()
table.sort(mods)
vim.iter(mods):each(require)
