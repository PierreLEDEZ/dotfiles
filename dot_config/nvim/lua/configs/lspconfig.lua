require("nvchad.configs.lspconfig").defaults()

local servers = {
  "html",
  "cssls",
  "pyright",
  -- Ajoute simplement ces serveurs :
  "ts_ls",         -- TypeScript / React
  "tailwindcss",   -- Tailwind CSS
  "emmet_ls",      -- Snippets HTML/JSX
  "eslint",        -- Linting
  "gopls",         -- Go
}

vim.lsp.enable(servers)

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client and client:supports_method("textDocument/inlayHint") then
      vim.lsp.inlay_hint.enable(true, { bufnr = args.buf })
    end
  end
})
-- read :h vim.lsp.config for changing options of lsp servers 
