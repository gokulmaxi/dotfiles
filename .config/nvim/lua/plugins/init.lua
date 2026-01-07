return {
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      vim.cmd.colorscheme("tokyonight")
    end,
  },
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("lualine").setup()
    end,
  },
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      local ok, configs = pcall(require, "nvim-treesitter.configs")
      if not ok then
        return
      end
      configs.setup({
        highlight = { enable = true },
        ensure_installed = {
          "bash",
          "json",
          "lua",
          "markdown",
          "toml",
          "vim",
          "vimdoc",
          "yaml",
        },
        auto_install = true,
      })
    end,
  },
  {
    "neovim/nvim-lspconfig",
  },
  {
    "williamboman/mason.nvim",
  },
  {
    "williamboman/mason-lspconfig.nvim",
  },
  {
    "hrsh7th/nvim-cmp",
  },
  {
    "hrsh7th/cmp-nvim-lsp",
  },
  {
    "hrsh7th/cmp-buffer",
  },
  {
    "hrsh7th/cmp-path",
  },
  {
    "saadparwaiz1/cmp_luasnip",
  },
  {
    "L3MON4D3/LuaSnip",
  },
  {
    "rafamadriz/friendly-snippets",
  },
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    config = function()
      local ok, wk = pcall(require, "which-key")
      if not ok then
        return
      end
      wk.setup()
      -- Leader groups for which-key hints.
      wk.add({
        { "<leader>c", group = "code" },
        { "<leader>s", group = "search" },
        { "<leader>t", group = "telescope" },
        { "<leader>w", group = "write" },
        { "<leader>q", group = "quit" },
        { "<leader>e", group = "explorer" },
        { "<leader>h", group = "search" },
      })
    end,
  },
  {
    "nvim-telescope/telescope.nvim",
    branch = "master",
    dependencies = {
      "nvim-lua/plenary.nvim",
      {
        "nvim-telescope/telescope-fzf-native.nvim",
        build = "make",
      },
    },
    config = function()
      local ok, telescope = pcall(require, "telescope")
      if not ok then
        return
      end
      telescope.setup({
        defaults = {
          sorting_strategy = "ascending",
          layout_config = { prompt_position = "top" },
          preview = { treesitter = true },
        },
      })
      pcall(telescope.load_extension, "fzf")
    end,
  },
}
