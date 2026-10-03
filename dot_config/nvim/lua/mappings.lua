require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

map("n", "<leader>lh", function()
  vim.lsp.buf.signature_help()
end, { desc = "LSP signature help" })

-- En mode insertion :
map("i", "<C-h>", function()
  vim.lsp.buf.signature_help()
end, { desc = "LSP signature help" })

-- Code actions
map("n", "<leader>ca", function()
  vim.lsp.buf.code_action()
end, { desc = "LSP Code action" })

map("n", "<leader>lh", function()
  vim.lsp.buf.signature_help()
end, { desc = "LSP Signature help" })

map("n", "<leader>rn", function()
  vim.lsp.buf.rename()
end, { desc = "LSP Rename" })

map("n", "gd", function()
  vim.lsp.buf.definition()
end, { desc = "LSP Go to definition" })

map("n", "gr", function()
  vim.lsp.buf.references()
end, { desc = "LSP References" })

map("n", "K", function()
  vim.lsp.buf.hover()
end, { desc = "LSP Hover doc" })

map("n", "<leader>d", function()
  vim.diagnostic.open_float()
end, { desc = "Diagnostic float" })

map("n", "[d", function()
  vim.diagnostic.goto_prev()
end, { desc = "Diagnostic prev" })

map("n", "]d", function()
  vim.diagnostic.goto_next()
end, { desc = "Diagnostic next" })

-- ─── Fichiers ──────────────────────────────────────────────────
map("i", "<C-h>", function()
  vim.lsp.buf.signature_help()
end, { desc = "LSP Signature help" })

-- Resync Treesitter (fix coloration JSX)
map("n", "<leader>rr", ":write | edit<CR>", { desc = "Resync Treesitter" })
-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
