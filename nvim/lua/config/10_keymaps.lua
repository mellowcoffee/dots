-- ┌─────────┐
-- │ Keymaps │
-- └─────────┘

local map = vim.keymap.set

-- Buffer navigation =================================================
map("n", "<S-l>", ":bnext<CR>", { desc = "Next buffer" })
map("n", "<S-h>", ":bprevious<CR>", { desc = "Previous buffer" })
map("n", "<leader>x", ":bdelete<CR>", { desc = "Close buffer" })

-- Editing ===========================================================  
map("n", "U", "<C-r>", { desc = "Redo" })

-- Terminal ==========================================================
map("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- Centered scrolling ================================================
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")
map("n", "{", "{zz")
map("n", "}", "}zz")

-- Quickfix ==========================================================
map("n", "<C-j>", ":cnext<CR>", { desc = "Next quickfix" })
map("n", "<C-k>", ":cprev<CR>", { desc = "Previous quickfix" })

-- Hungarian layout remaps ===========================================
map("n", "é", ":")
map("n", "É", ";")
map("n", "ő", "{")
map("n", "ú", "}")
map("n", "Ő", "[")
map("n", "Ú", "]")

-- Transparency toggle ===============================================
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

map("n", "<leader>gt", toggle_transparency, { desc = "Toggle transparent background" })

-- Background toggle =================================================
local function toggle_background()
    local is_dark = vim.o.background == "dark"
    if is_dark then
        vim.cmd("se bg=light")
    else
        vim.cmd("se bg=dark")
    end
end

map("n", "<leader>gb", toggle_background, { desc = "Toggle dark/light mode" })
