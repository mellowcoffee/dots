return {
  {
    "Aejkatappaja/cendre",
    opts = {
      background = "medium",
      italic_virtual_text = true
    }
  },
  { "Aejkatappaja/sora" },
  {
    "ayu-theme/ayu-vim",
    config = function()
     vim.g.ayucolor = "mirage"
    end
  },
  { "blazkowolf/gruber-darker.nvim" },
  { "casedami/neomodern.nvim" },
  { "catppuccin/nvim" },
  { "datsfilipe/vesper.nvim" },
  {
    "ellisonleao/gruvbox.nvim",
    config = true,
    opts = {
      bold = false,
      transparent_mode = false,
      contrast = "",
      italic = {
        strings = true,
        emphasis = false,
        comments = true,
        operators = false,
        folds = true,
      },
    },
  },
  { "everviolet/nvim", name = "evergarden" },
  { "folke/tokyonight.nvim" },
  { "gbprod/nord.nvim" },
  { "gmr458/cold.nvim" },
  { "jaredgorski/fogbell.vim" },
  { "junegunn/seoul256.vim" },
  { "lucasadelino/conifer.nvim" },
  { "mellow-theme/mellow.nvim" },
  { "Mofiqul/vscode.nvim" },
  { "olivercederborg/poimandres.nvim" },
  { "ptdewey/darkearth-nvim" },
  { "rakr/vim-two-firewatch" },
  { "ramojus/mellifluous.nvim" },
  { "rebelot/kanagawa.nvim" },
  { "rose-pine/neovim", name = "rose-pine" },
  {
    "sainnhe/everforest",
    config = function()
      vim.g.everforest_background = "soft"
      vim.g.everforest_enable_italic = 1
      vim.g.everforest_colors_override = { bg0 = { "#21272b", "234" } }
    end
  },
  {
    "sainnhe/gruvbox-material",
    config = function()
      vim.g.gruvbox_material_foreground = "mix"
      vim.g.gruvbox_material_background = "medium"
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
    end
  },
  {
    "sainnhe/sonokai",
    config = function()
      vim.g.sonokai_style = "espresso"
      vim.g.sonokai_enable_italic = 1
    end
  },
  { "savq/melange-nvim" },
  { "thesimonho/kanagawa-paper.nvim" },
  { "vague-theme/vague.nvim" },
  { "vv9k/bogster" },
  {
    "WTFox/jellybeans.nvim",
    opts = { bold = false },
  },
  { "webhooked/kanso.nvim" },
  { "xero/miasma.nvim" },
  { "YorickPeterse/Autumn.vim" },
  {
    "zenbones-theme/zenbones.nvim",
    dependencies = "rktjmp/lush.nvim",
  },
  {
    "phha/zenburn.nvim",
    opts = {}
  },
  { dir = "~/dev/lua/ferra.nvim" }
}
