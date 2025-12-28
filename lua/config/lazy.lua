-- ~/.config/nvim/lua/plugins/config/lazy.lua

return require("lazy").setup({
  -- === CORE UI/NAVIGATION ===

  -- goolord/alpha-nvim (Start Screen)
  {
    "goolord/alpha-nvim",
    config = function()
      require("alpha").setup(require("alpha.themes.startify").config)
    end,
  },

  -- akinsho/bufferline.nvim (Buffer Tabs)
  {
    "akinsho/bufferline.nvim",
    dependencies = "nvim-tree/nvim-web-devicons",
    config = function()
      require("bufferline").setup({})
    end,
  },

  -- nvim-lualine/lualine.nvim (Status line)
  {
    "nvim-lualine/lualine.nvim",
    config = function()
      require("lualine").setup({
        options = {
          theme = "auto",
        },
        sections = {
          lualine_c = { { "filename", path = 1 } },
        },
      })
    end,
  },

  -- nvim-tree.lua & nvim-web-devicons (File Explorer & Icons)
  {
    "nvim-tree/nvim-tree.lua",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    config = function()
      require("nvim-tree").setup({
        renderer = {
          icons = {
            git_placement = "before",
            show = {
              file = false,
              folder = false,
              folder_arrow = false,
              git = true,
            },
          },
        },
      })
    end,
  },

  -- nvim-telescope/telescope.nvim (Fuzzy Finder)
  {
    "nvim-telescope/telescope.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
  },

  -- === EDITING & UTILITIES ===

  -- echasnovski/mini.pairs (Bracket/Quote Autocompletion)
  {
    "echasnovski/mini.pairs",
    event = "VeryLazy",
    config = function()
      require("mini.pairs").setup({})
    end,
  },

  -- nvim-treesitter/nvim-treesitter (Syntax Highlighting & Indentation)
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    event = "BufReadPost",
    config = function()
      require("nvim-treesitter.configs").setup({
        highlight = { enable = true },
        indent = { enable = true },
        ensure_installed = {
          "c",
          "cpp",
          "python",
          "rust",
          "nu",
          "fish",
          "bash",
        },
      })
    end,
  },

  -- folke/noice.nvim (Better messages)
  {
    "folke/noice.nvim",
    dependencies = {
      "MunifTanjim/nui.nvim",
      "rcarriga/nvim-notify",
    },
    config = function()
      require("noice").setup({
        routes = {
          {
            filter = {
              event = "notify",
              find = "No information available",
            },
            view = "popup",
          },
        },
      })
    end,
  },

  -- === LSP & FORMATTING ===

  -- williamboman/mason.nvim (LSP/Formatter installer)
  {
    "williamboman/mason.nvim",
    build = ":MasonUpdate",
    config = function()
      require("mason").setup()
    end,
  },

  -- neovim/nvim-lspconfig (LSP Configuration)
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "williamboman/mason.nvim",
      "mason-org/mason-lspconfig.nvim",
    },
    config = function()
      require("mason-lspconfig").setup({
        ensure_installed = {
          "lua_ls",
          "pyright",
          "rust_analyzer",
        },
        handlers = {
          function(server_name)
            require("lspconfig")[server_name].setup({})
          end,
        },
      })
    end,
  },

  -- stevearc/conform.nvim (Formatter)
  {
    "stevearc/conform.nvim",
    config = function()
      require("conform").setup({
        formatters_by_ft = {
          lua = { "stylua" },
          python = { "black", "isort" },
        },
      })
      -- Autoformat on file save
      vim.api.nvim_create_autocmd({ "BufWritePre" }, {
        pattern = { "*" },
        callback = function(args)
          require("conform").format({ bufnr = args.buf })
        end,
      })
    end,
  },

  -- vim-move
  {
    "fedepujol/move.nvim",
    config = function()
      -- This loads the plugin's commands
      require("move").setup({})

      local opts = { noremap = true, silent = true }

      -- Normal mode
      vim.keymap.set("n", "<A-j>", ":MoveLine(1)<CR>", opts)
      vim.keymap.set("n", "<A-k>", ":MoveLine(-1)<CR>", opts)

      -- Visual mode
      vim.keymap.set("v", "<A-j>", ":MoveBlock(1)<CR>", opts)
      vim.keymap.set("v", "<A-k>", ":MoveBlock(-1)<CR>", opts)
    end,
  },
})
