local ok_cmp, cmp = pcall(require, "cmp")
if not ok_cmp then
  return
end

local compare = require("cmp.config.compare")
local ok_luasnip, luasnip = pcall(require, "luasnip")
if not ok_luasnip then
  return
end

require("luasnip.loaders.from_vscode").lazy_load()

cmp.setup({
  snippet = {
    expand = function(args)
      luasnip.lsp_expand(args.body)
    end,
  },
  mapping = cmp.mapping.preset.insert({
    ["<C-n>"] = cmp.mapping.select_next_item(),
    ["<C-p>"] = cmp.mapping.select_prev_item(),
    ["<C-d>"] = cmp.mapping.scroll_docs(4),
    ["<C-u>"] = cmp.mapping.scroll_docs(-4),
    ["<C-Space>"] = cmp.mapping.complete(),
    ["<CR>"] = cmp.mapping.confirm({ select = true }),
    ["<Tab>"] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_next_item()
      elseif luasnip.expand_or_jumpable() then
        luasnip.expand_or_jump()
      else
        fallback()
      end
    end, { "i", "s" }),
    ["<S-Tab>"] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_prev_item()
      elseif luasnip.jumpable(-1) then
        luasnip.jump(-1)
      else
        fallback()
      end
    end, { "i", "s" }),
  }),
  sources = cmp.config.sources({
    { name = "nvim_lsp" },
    { name = "luasnip" },
    { name = "path" },
    { name = "buffer" },
  }),
  formatting = {
    format = function(entry, item)
      local detail = item.detail or ""
      local doc = ""
      if type(item.documentation) == "string" then
        doc = item.documentation
      elseif type(item.documentation) == "table" and item.documentation.value then
        doc = item.documentation.value
      end
      local text = (detail .. " " .. doc):lower()
      if text:find("required", 1, true) then
        item.menu = (item.menu or "") .. " [req]"
      end
      return item
    end,
  },
})

local function is_required_item(entry)
  local item = entry.completion_item or {}
  local detail = item.detail or ""
  local doc = ""
  if type(item.documentation) == "string" then
    doc = item.documentation
  elseif type(item.documentation) == "table" and item.documentation.value then
    doc = item.documentation.value
  end
  local text = (detail .. " " .. doc):lower()
  return text:find("required", 1, true) ~= nil
end

cmp.setup.filetype({ "terraform", "terraform-vars", "hcl" }, {
  sorting = {
    comparators = {
      function(entry1, entry2)
        local a = is_required_item(entry1)
        local b = is_required_item(entry2)
        if a ~= b then
          return a
        end
      end,
      compare.offset,
      compare.exact,
      compare.score,
      compare.recently_used,
      compare.locality,
      compare.kind,
      compare.sort_text,
      compare.length,
      compare.order,
    },
  },
})
