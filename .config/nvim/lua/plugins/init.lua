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
        { "<leader>a", group = "AI/Claude Code" },
        { "<leader>b", group = "Buffers" },
        { "<leader>c", group = "Code" },
        { "<leader>e", group = "Explorer" },
        { "<leader>g", group = "Git" },
        { "<leader>p", group = "Projects" },
        { "<leader>q", group = "Quit" },
        { "<leader>s", group = "Search" },
        { "<leader>t", group = "Telescope" },
        { "<leader>w", group = "Windows" },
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
  {
    "lewis6991/gitsigns.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      local ok, gitsigns = pcall(require, "gitsigns")
      if not ok then
        return
      end
      gitsigns.setup()
    end,
  },
  {
    "ahmedkhalf/project.nvim",
    dependencies = { "nvim-telescope/telescope.nvim" },
    config = function()
      local ok, project = pcall(require, "project_nvim")
      if not ok then
        return
      end
      project.setup({
        detection_methods = { "pattern" },
        patterns = { ".git", "Makefile", "package.json", "pyproject.toml", "go.mod" },
      })
      local ok_telescope, telescope = pcall(require, "telescope")
      if ok_telescope then
        pcall(telescope.load_extension, "projects")
      end
    end,
  },
  {
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      local ok, nvim_tree = pcall(require, "nvim-tree")
      if not ok then
        return
      end
      nvim_tree.setup({
        view = { width = 32 },
        renderer = { icons = { show = { git = true, folder = true, file = true } } },
        filters = { dotfiles = false },
      })
    end,
  },
  {
    "allaman/tf.nvim",
    ft = { "terraform", "terraform-vars", "hcl" },
    opts = {
      doc = {
        default_action = "open",
      },
    },
  },
  {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {},
  },
  {
    "coder/claudecode.nvim",
    dependencies = { "folke/snacks.nvim" },
    config = true,
  },
}
