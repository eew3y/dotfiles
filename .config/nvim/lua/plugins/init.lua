return {
  {
    "stevearc/conform.nvim",
    -- event = 'BufWritePre', -- uncomment for format on save
    opts = require "configs.conform",
  },

  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        -- Базові
        "vim", "lua", "vimdoc", "html", "css",
        
        -- Linux / Адміністрування / Конфіги
        "bash",          -- Скрипти .sh
        "json",          -- JSON файли
        "yaml",          -- YAML (часто для Docker, Kubernetes, CI/CD)
        "toml",          -- TOML (конфіги Rust, Starship тощо)
        "dockerfile",    -- Docker
        "make",          -- Makefile
        "cmake",         -- CMake
        "markdown",      -- Документація .md
        "regex",         -- Регулярні вирази
        "python",        -- Часто зустрічається в системних утилітах
        "ssh_config",    -- Конфіги SSH
        "diff",          -- Перегляд правок/патчів
        "gitignore",     -- Файли ігнорування git
        "git_config",     -- Файли ігнорування git
        "rust",
      },
    },
  },
}
