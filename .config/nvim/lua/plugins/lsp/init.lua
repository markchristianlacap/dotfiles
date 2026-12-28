vim.diagnostic.config({ virtual_text = true })
require("plugins.lsp.mason")
require("plugins.lsp.conform")
require("plugins.lsp.lua")
require("plugins.lsp.typescript")
require("plugins.lsp.csharp")
vim.lsp.enable({
  "lua_ls",
  "roslyn",
  "vtsls",
  "vue_ls",
  "bashls",
  "docker_language_server",
  "eslint",
  "html",
  "intelephense",
  "jsonls",
  "marksman",
  "unocss",
  "cssls",
  "cspell_ls",
  "copilot",
  "rust_analyzer",
})
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(ev)
    local bufnr = ev.buf
    local client = assert(vim.lsp.get_client_by_id(ev.data.client_id))

    if client:supports_method(vim.lsp.protocol.Methods.textDocument_inlineCompletion, bufnr) then
      vim.lsp.inline_completion.enable(true, { bufnr = bufnr })
      vim.keymap.set(
        "i",
        "<C-g>",
        vim.lsp.inline_completion.get,
        { desc = "LSP: accept inline completion", buffer = bufnr }
      )
      vim.keymap.set(
        "i",
        "<C-f>",
        vim.lsp.inline_completion.select,
        { desc = "LSP: switch inline completion", buffer = bufnr }
      )
    end

    vim.keymap.set("n", "K", vim.lsp.buf.hover, { desc = "Show documentation", buffer = ev.buf })
    vim.keymap.set("n", "<leader>D", vim.lsp.buf.type_definition, { desc = "Go to type definition", buffer = ev.buf })
    vim.keymap.set({ "n", "v" }, "<leader>la", vim.lsp.buf.code_action, { desc = "Show code actions", buffer = ev.buf })
    vim.keymap.set("n", "<leader>lr", vim.lsp.buf.rename, { desc = "Rename symbol", buffer = ev.buf })
    vim.keymap.set({ "n", "v" }, "<leader>lR", "<cmd>lsp restart<cr>", { desc = "Restart LSP", buffer = ev.buf })
    vim.keymap.set("n", "<leader>lf", vim.lsp.buf.format, { desc = "Format buffer", buffer = ev.buf })
    vim.keymap.set("n", "<leader>ld", vim.diagnostic.open_float, { desc = "Show line diagnostics", buffer = ev.buf })
    vim.keymap.set("n", "]d", function()
      vim.diagnostic.jump({ count = 1, float = true })
    end, { desc = "Go to next diagnostic" })

    vim.keymap.set("n", "[d", function()
      vim.diagnostic.jump({ count = -1, float = true })
    end, { desc = "Go to previous diagnostic" })
  end,
})
