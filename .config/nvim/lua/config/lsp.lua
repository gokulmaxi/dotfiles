local ok_cmp, cmp_nvim_lsp = pcall(require, "cmp_nvim_lsp")
local capabilities = vim.lsp.protocol.make_client_capabilities()
if ok_cmp then
  capabilities = cmp_nvim_lsp.default_capabilities(capabilities)
end

vim.diagnostic.config({
  virtual_lines = true,
})

local ok_mason, mason = pcall(require, "mason")
if ok_mason then
  mason.setup()
end

local ok_mason_lsp, mason_lspconfig = pcall(require, "mason-lspconfig")
if ok_mason_lsp then
  mason_lspconfig.setup({
    ensure_installed = {
      "pyright",
      "lua_ls",
      "jsonls",
      "yamlls",
      "bashls",
      "marksman",
      "terraformls",
    },
    automatic_installation = true,
  })
end

local root_from = function(markers)
  return vim.fs.root(0, markers)
end

local servers = {
  pyright = {
    cmd = { "pyright-langserver", "--stdio" },
    filetypes = { "python" },
    root_dir = root_from({ "pyproject.toml", "setup.py", "setup.cfg", "requirements.txt", ".git" }),
    settings = {
      python = {
        pythonPath = vim.fn.exepath("python3"),
      },
    },
  },
  lua_ls = {
    cmd = { "lua-language-server" },
    filetypes = { "lua" },
    root_dir = root_from({ ".git", ".luarc.json", ".luarc.jsonc" }),
    settings = {
      Lua = {
        diagnostics = { globals = { "vim" } },
        workspace = { checkThirdParty = false },
      },
    },
  },
  jsonls = {
    cmd = { "vscode-json-language-server", "--stdio" },
    filetypes = { "json", "jsonc" },
    root_dir = root_from({ ".git", "package.json" }),
  },
  yamlls = {
    cmd = { "yaml-language-server", "--stdio" },
    filetypes = { "yaml", "yml" },
    root_dir = root_from({ ".git" }),
  },
  bashls = {
    cmd = { "bash-language-server", "start" },
    filetypes = { "sh", "bash", "zsh" },
    root_dir = root_from({ ".git" }),
  },
  marksman = {
    cmd = { "marksman", "server" },
    filetypes = { "markdown" },
    root_dir = root_from({ ".git" }),
  },
  terraformls = {
    cmd = { "terraform-ls", "serve" },
    filetypes = { "terraform", "terraform-vars", "hcl" },
    root_dir = root_from({ ".git", ".terraform", "main.tf", "variables.tf", "providers.tf" }),
    settings = {
      terraform = {
        experimentalFeatures = {
          prefillRequiredFields = true,
        },
      },
    },
  },
}

for server, config in pairs(servers) do
  vim.lsp.config(server, vim.tbl_extend("force", {
    capabilities = capabilities,
  }, config))
  vim.lsp.enable(server)
end
