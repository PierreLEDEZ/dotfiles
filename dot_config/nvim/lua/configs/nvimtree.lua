local nvim_tree_config = require("nvim-tree.config")

local default_git = require("nvim-tree.constants").git

local git_symbols = vim.tbl_deep_extend("force", default_git, {
  untracked = "?"
})

return {
  renderer = {
    icons = {
      glyphs = {
        git = git_symbols,
      },
    },
  },
}
