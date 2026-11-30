-- ┌──────────────┐
-- │ Autocommands │
-- └──────────────┘

local autocmd = vim.api.nvim_create_autocmd
local augroup = vim.api.nvim_create_augroup

-- Highlight text on yank ============================================
autocmd("TextYankPost", {
  group = augroup("highlight-yank", { clear = true }),
  callback = function() vim.highlight.on_yank() end,
})

-- Italic ampersand across colorschemes ==============================
-- This is a preference of mine, I just really like the italic
-- ampersand of Lilex / IBM Plex Mono.
autocmd("ColorScheme", {
  group = augroup("ampersand-italic", { clear = true }),
  callback = function()
    vim.api.nvim_set_hl(0, "Ampersand", { italic = true })
    vim.fn.matchadd("Ampersand", "&", 100)
  end,
})

-- Recolor number column to the colorscheme's background color =======
autocmd("ColorScheme", {
  callback = function()
    local normal = vim.api.nvim_get_hl(0, { name = "Normal" })
    local bg = normal.bg
    for _, group in ipairs({ "LineNr", "LineNrAbove", "LineNrBelow", "SignColumn", "CursorLineNr", "FoldColumn" }) do
      local hl = vim.api.nvim_get_hl(0, { name = group })
      hl.bg = bg
      vim.api.nvim_set_hl(0, group, hl)
    end
  end,
})

autocmd("FileType", {
  pattern = "tmux",
  callback = function(ev)
    vim.schedule(function()
      vim.treesitter.stop(ev.buf)
      vim.bo[ev.buf].syntax = "tmux"
    end)
  end,
})

-- Per-colorscheme overrides =========================================

-- Gruvbox
autocmd("ColorScheme", {
  pattern = "gruvbox",
  group = vim.api.nvim_create_augroup("gruvbox-overrides", { clear = true }),
  callback = function()
    local hls = { "Type", "Structure", "DiagnosticWarn", "@variable.builtin", "@constant.builtin", "@function.builtin",
      "@type", "@type.builtin", "@string", "@comment", "@tag" }
    for _, v in ipairs(hls) do
      local hl = vim.api.nvim_get_hl(0, { name = v, link = false })
      hl.italic = true
      vim.api.nvim_set_hl(0, v, hl)
    end
  end,
})

-- autocmd("ColorScheme", {
--   pattern = "cendre",
--   group = vim.api.nvim_create_augroup("cendre-overrides", { clear = true }),
--   callback = function()
--     local hls = { "Type", "Structure", "DiagnosticWarn", "@variable.builtin", "@constant.builtin", "@function.builtin",
--       "@type", "@type.builtin", "@string", "@comment", "@tag" }
--     for _, v in ipairs(hls) do
--       local hl = vim.api.nvim_get_hl(0, { name = v, link = false })
--       hl.italic = true
--       vim.api.nvim_set_hl(0, v, hl)
--     end
--   end,
-- })
