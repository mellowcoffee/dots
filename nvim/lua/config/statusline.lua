local M = {}

M.path_budget = 40

local MODES = setmetatable({
  n = "NOR",
  i = "INS",
  v = "VIS",
  V = "V-L",
  [""] = "V-B",
  s = "SEL",
  S = "S-L",
  ["\19"] = "S-B",
  R = "REP",
  c = "CMD",
  r = "PMT",
  ["!"] = "SH",
  t = "TER",
}, { __index = function() return "???" end })

local FLAGS = {
  { function() return vim.bo.modified end, "+" },
  { function() return vim.bo.readonly or not vim.bo.modifiable end, "-" },
}

local function escape(s)
  return (s:gsub("%%", "%%%%"))
end

local function segment_mode()
  return MODES[vim.api.nvim_get_mode().mode:sub(1, 1)] .. "  "
end

local function segment_name()
  local f = vim.fn.expand("%:.")
  if f == "" then return "[scratch]" end
  if #f > M.path_budget then f = vim.fn.pathshorten(f) end
  return escape(f)
end

local function segment_flags()
  local out = vim.tbl_map(
    function(spec) return spec[1]() and spec[2] or "" end,
    FLAGS
  )
  local s = table.concat(out)
  return s == "" and "" or " [" .. s .. "]"
end

function M.render()
  return table.concat({
    " ",
    -- segment_mode(),
    segment_name(),
    segment_flags(),
    "%=",
    "%l:%c",
    "  ",
    "%p%%",
    " ",
  })
end

local function transparent()
  local hl = { bg = "NONE", ctermbg = "NONE" }
  vim.api.nvim_set_hl(0, "StatusLine", hl)
  vim.api.nvim_set_hl(0, "StatusLineNC", vim.tbl_extend("force", hl, { fg = "#585858" }))
end

function M.setup(opts)
  for k, v in pairs(opts or {}) do M[k] = v end

  vim.opt.statusline = "%!v:lua.require'config.statusline'.render()"
  vim.opt.laststatus = 3
  vim.opt.ruler = false

  transparent()
  vim.api.nvim_create_autocmd("ColorScheme", {
    group = vim.api.nvim_create_augroup("StatuslineTransparent", { clear = true }),
    callback = transparent,
  })
end

return M
