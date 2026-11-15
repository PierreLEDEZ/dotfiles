local orig_notify = vim.notify
vim.notify = function(msg, ...)
  if type(msg) == "string" and msg:find("conceal_line") then
    return
  end
  orig_notify(msg, ...)
end

return {

  {
    "stevearc/conform.nvim",
    event = 'BufWritePre', -- uncomment for format on save
    opts = require "configs.conform",
  },

  -- These are some examples, uncomment them if you want to see them work!
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  {
    "ggandor/lightspeed.nvim",
    event = "VimEnter",
  },

  -- test new blink
  { import = "nvchad.blink.lazyspec" },

  {
    "mason-org/mason.nvim",
    opts = {
      "lua-language-server",
      "stylua",
      "html-lsp",
      "css-lsp",
      "prettier",
      -- Le premier registre qui définit un paquet l'emporte : mason-org d'abord,
      -- sinon jdtls vient de nvim-java (sans lombok.jar, cf. ftplugin/java.lua)
      registries = {
        "github:mason-org/mason-registry",
        "github:nvim-java/mason-registry",
      },
    }
  },

  {
    "ray-x/lsp_signature.nvim",
    event = "VeryLazy",
    config = function()
      require("lsp_signature").setup({
        bind = true,
        hint_enable = true,
        floating_window = true,
        handler_opts = { border = "rounded" },
      })
    end,
  },
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    opts = {
      ensure_installed = {
        "vim", "lua", "vimdoc",
        "html", "css", "python",
        "javascript", "tsx", "typescript",
        "go", "gomod", "gosum",
      },
    },
  },
  {
    "kdheepak/lazygit.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    cmd = { "LazyGit", "LazyGitConfig", "LazyGitCurrentFile", "LazyGitFilter" },
    keys = {
      { "<leader>gg", "<cmd>LazyGit<cr>", desc = "Open LazyGit" },
    },
  },
  {
    'mrcjkb/rustaceanvim',
    version = '^8', -- Recommended
    lazy = false, -- This plugin is already lazy
  },

  -- Formattage avec prettier
  {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    opts = {
      formatters_by_ft = {
        javascript = { "prettier" },
        javascriptreact = { "prettier" },
        typescript = { "prettier" },
        typescriptreact = { "prettier" },
        css = { "prettier" },
        html = { "prettier" },
        json = { "prettier" }
      },
      format_on_save = { timeout_ms = 500, lsp_fallback = true },
    }
  },

  -- Coloration Tailwind dans le code
  {
    "themaxmarchuk/tailwindcss-colors.nvim",
    config = function()
      require("tailwindcss-colors").setup()
    end,
  },

  -- Auto-fermeture des balises JSX
  {
    "windwp/nvim-ts-autotag",
    ft = { "html", "javascript", "javascriptreact", "typescript", "typescriptreact" },
    config = function()
      require("nvim-ts-autotag").setup()
    end,
  },

  {
    "stevearc/dressing.nvim",
    event = "VeryLazy",
    config = function()
      require("dressing").setup()
    end,
  },
  {
    "mfussenegger/nvim-jdtls",
    ft = "java", -- chargé uniquement pour les fichiers Java
  },
  {
  'nvim-java/nvim-java',
  config = function()
    require('java').setup()
    vim.lsp.enable('jdtls')
  end,
},
{
  "JavaHello/spring-boot.nvim",
  ft = { "java", "yaml", "jproperties" },
  dependencies = {
    "mfussenegger/nvim-jdtls",
    "ibhagwan/fzf-lua", -- optionnel : UI de sélection de symboles (telescope marche aussi)
  },
  opts = {},
},
  {
  "folke/snacks.nvim",
  lazy=false,
  opts = {
    scroll = {
      animate = {
        duration = { step = 15, total = 200 },
        easing = "linear",
      },
    },
  },
},
}
