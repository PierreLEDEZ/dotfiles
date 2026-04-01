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

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
