-- Gruvbox Material
vim.g.gruvbox_material_foreground = "material"
vim.g.gruvbox_material_background = "hard"
vim.g.gruvbox_material_ui_contrast = "high"
vim.g.gruvbox_material_enable_italic = 1
vim.g.gruvbox_material_enable_bold = 0
vim.g.gruvbox_material_float_style = "blend"
vim.g.gruvbox_material_statusline_style = "original"
vim.g.gruvbox_material_cursor = "auto"
vim.g.gruvbox_material_visual = "blue background"
vim.g.gruvbox_material_diagnostic_virtual_text = "highlighted"
vim.g.gruvbox_material_diagnostic_text_highlight = 1
vim.g.gruvbox_material_diagnostic_line_highlight = 1
-- vim.g.gruvbox_material_colors_override = { bg0 = { "#181a1b", "234" } }

-- Ayu
vim.g.ayucolor = "mirage"

-- Everforest
vim.g.everforest_background = "hard"
vim.g.everforest_enable_italic = 1
vim.g.everforest_colors_override = { bg0 = { "#21272b", "234" } }

-- Zenbones
vim.g.zenbones = { darkness = "default" }

-- Sonokai
vim.g.sonokai_style = "espresso"
vim.g.sonokai_enable_italic = 1

-- Cendre
require("cendre").setup {
    background = "hard",
    italic_virtual_text = true
}

-- Gruvbox
vim.api.nvim_create_autocmd("ColorScheme", {
  pattern = "gruvbox",
  group = vim.api.nvim_create_augroup("gruvbox-overrides", { clear = true }),
  callback = function()
    local hls = { "Type", "Structure", "DiagnosticWarn", "@variable.builtin", "@constant.builtin", "@function.builtin", "@type", "@type.builtin", "@string", "@comment", "@tag" }
    for _, v in ipairs(hls) do
      local hl = vim.api.nvim_get_hl(0, { name = v, link = false })
      hl.italic = true
      vim.api.nvim_set_hl(0, v, hl)
    end
  end,
})

-- Active colorscheme
vim.schedule(function()
  vim.cmd("colorscheme gruvbox")
end)

-- Transparency toggle
local function toggle_transparency()
  local is_transparent = vim.api.nvim_get_hl(0, { name = "Normal" }).bg == nil
  if is_transparent then
    vim.cmd("colorscheme " .. vim.g.colors_name)
  else
    local groups = { "Normal", "NormalFloat", "NormalNC", "SignColumn", "LineNr" }
    for _, group in ipairs(groups) do
      vim.api.nvim_set_hl(0, group, { bg = "none", ctermbg = "none" })
    end
    vim.api.nvim_set_hl(0, "CursorLine", { bg = "#2a2a2a", blend = 21 })
  end
end

vim.keymap.set("n", "<leader>gt", toggle_transparency, { desc = "Toggle transparent background" })

local function toggle_background()
    local is_dark = vim.o.background == "dark"
    if is_dark then
        vim.cmd("se bg=light")
    else
        vim.cmd("se bg=dark")
    end
end

vim.keymap.set("n", "<leader>gb", toggle_background, { desc = "Toggle dark/light mode" })
