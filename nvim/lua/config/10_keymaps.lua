-- ┌─────────┐
-- │ Keymaps │
-- └─────────┘

local map = vim.keymap.set

-- Buffer navigation =================================================
map("n", "<S-l>", ":bnext<CR>", { desc = "Next buffer" })
map("n", "<S-h>", ":bprevious<CR>", { desc = "Previous buffer" })
map("n", "<leader>x", ":bdelete<CR>", { desc = "Close buffer" })
map("n", "<C-h>", "<C-w>h", { desc = "Select pane to the left" })
map("n", "<C-j>", "<C-w>j", { desc = "Select pane to below" })
map("n", "<C-k>", "<C-w>k", { desc = "Select pane to above" })
map("n", "<C-l>", "<C-w>l", { desc = "Select pane to the right" })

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
map("n", "<C-S-j>", ":cnext<CR>", { desc = "Next quickfix" })
map("n", "<C-s-k>", ":cprev<CR>", { desc = "Previous quickfix" })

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

-- Tab width =========================================================
local function set_tab_width()
  local buf = vim.api.nvim_get_current_buf()

  local apply = function(n)
    vim.bo[buf].tabstop = n
    vim.bo[buf].shiftwidth = n
    vim.bo[buf].softtabstop = n
  end

  local parse = function(s)
    local n = tonumber(s)
    return (n and n > 0 and n % 1 == 0) and n or nil
  end

  if vim.v.count > 0 then
    return apply(vim.v.count)
  end

  vim.ui.input({ prompt = "Tab width: " }, function(s)
    local n = s and parse(s)
    if n then
      apply(n)
    elseif s then
      vim.notify("Invalid tab width: " .. s, vim.log.levels.WARN)
    end
  end)
end
map("n", "<leader>gs", set_tab_width, { desc = "Set tab width" })
