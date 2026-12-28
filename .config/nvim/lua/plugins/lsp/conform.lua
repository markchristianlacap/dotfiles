local function eslint_or_lsp(bufnr)
  local clients = vim.lsp.get_clients({ bufnr = bufnr, name = "eslint" })
  if #clients > 0 then
    vim.cmd("LspEslintFixAll")
    return { lsp_format = "never" }
  end

  return { lsp_format = "first" }
end

local formatters_by_ft = {
  lua = { "stylua" },
  cs = { "csharpier", lsp_format = "first" },
  ["*"] = {},
}

for _, filetype in ipairs({ "vue", "typescript", "javascript", "json" }) do
  formatters_by_ft[filetype] = eslint_or_lsp
end

require("conform").setup({
  formatters_by_ft = formatters_by_ft,
  timeout_ms = 5000,
  format_on_save = {},
})
