return {
  {
    "stevearc/conform.nvim",
    -- event = 'BufWritePre', -- uncomment for format on save
    opts = require "configs.conform",
  },

  -- These are some examples, uncomment them if you want to see them work!
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  -- test new blink
  -- { import = "nvchad.blink.lazyspec" },

  {
    "nvim-tree/nvim-tree.lua",
    opts = {
      filters = { git_ignored = false },
    },
  },

  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "vim",
        "lua",
        "vimdoc",
        "html",
        "css",
        "go",
        "gomod",
        "gowork",
        "gosum",
        "typescript",
        "tsx",
        "javascript",
        "json",
        "yaml",
        "dockerfile",
        "terraform",
        "helm",
        "markdown",
        "markdown_inline",
      },
    },
  },

  {
    "williamboman/mason.nvim",
    opts = {
      ensure_installed = {
        -- LSPs
        "gopls",
        "typescript-language-server",
        "dockerfile-language-server",
        "helm-ls",
        "terraform-ls",
        "json-lsp",
        "yaml-language-server",
        -- formatters / tools
        "gofumpt",
        "goimports",
        "prettier",
        -- debuggers
        "delve",
      },
    },
  },

  {
    "mfussenegger/nvim-dap",
  },

  {
    "leoluz/nvim-dap-go",
    ft = "go",
    dependencies = "mfussenegger/nvim-dap",
    config = function(_, opts)
      require("dap-go").setup(opts)
    end,
  },

  {
    "NickvanDyke/opencode.nvim",
    lazy = false, -- this repo's NvChad defaults every plugin to lazy=true; force eager load
    dependencies = {
      -- Recommended for `ask()`, and required for `toggle()` -- otherwise optional
      { "folke/snacks.nvim", opts = { input = { enabled = true } } },
    },
    config = function()
      -- `require("opencode").toggle()` no longer exists in current opencode.nvim --
      -- toggling the embedded terminal is now done via snacks.terminal directly.
      local opencode_cmd = "opencode"
      local snacks_terminal_opts = {
        win = { position = "right", enter = false },
      }

      vim.g.opencode_opts = {
        server = {
          start = function()
            require("snacks.terminal").open(opencode_cmd, snacks_terminal_opts)
          end,
        },
      }

      -- Required for `opts.auto_reload`
      vim.opt.autoread = true

      -- Recommended/example keymaps
      -- Normal mode only: the plugin's own README warns that binding a
      -- <leader>-prefixed key in terminal mode too adds input delay to every
      -- <leader> keystroke while typing inside the embedded terminal.
      vim.keymap.set("n", "<leader>ot", function()
        require("snacks.terminal").toggle(opencode_cmd, snacks_terminal_opts)
      end, { desc = "Toggle embedded" })
      vim.keymap.set("n", "<leader>oa", function()
        require("opencode").ask("@cursor: ")
      end, { desc = "Ask about this" })
      vim.keymap.set("v", "<leader>oa", function()
        require("opencode").ask("@selection: ")
      end, { desc = "Ask about selection" })
      vim.keymap.set("n", "<leader>o+", function()
        require("opencode").prompt("@buffer", { append = true })
      end, { desc = "Add buffer to prompt" })
      vim.keymap.set("v", "<leader>o+", function()
        require("opencode").prompt("@selection", { append = true })
      end, { desc = "Add selection to prompt" })
      vim.keymap.set("n", "<leader>oe", function()
        require("opencode").prompt("Explain @cursor and its context")
      end, { desc = "Explain this code" })
      vim.keymap.set("n", "<leader>on", function()
        require("opencode").command("session_new")
      end, { desc = "New session" })
      vim.keymap.set("n", "<S-C-u>", function()
        require("opencode").command("messages_half_page_up")
      end, { desc = "Messages half page up" })
      vim.keymap.set("n", "<S-C-d>", function()
        require("opencode").command("messages_half_page_down")
      end, { desc = "Messages half page down" })
      vim.keymap.set({ "n", "v" }, "<leader>os", function()
        require("opencode").select()
      end, { desc = "Select prompt" })
    end,
  },

  {
    "lewis6991/gitsigns.nvim",
    opts = {
      current_line_blame = true,
      current_line_blame_opts = {
        delay = 300,
      },
      -- Keep the blame text short so it doesn't overflow the window on long lines.
      -- Must return a list of {text, highlight} chunks, not a plain string.
      current_line_blame_formatter = function(_, blame)
        if blame.author == "Not Committed Yet" then
          return { { "  Uncommitted changes", "GitSignsCurrentLineBlame" } }
        end
        local author = blame.author or "Unknown"
        local summary = blame.summary or ""
        if #summary > 30 then
          summary = summary:sub(1, 27) .. "..."
        end
        local date = blame.author_time and os.date("%Y-%m-%d", blame.author_time) or ""
        return {
          { string.format("  %s, %s - %s", author, date, summary), "GitSignsCurrentLineBlame" },
        }
      end,
      on_attach = function(bufnr)
        local gs = require "gitsigns"
        local function map(mode, l, r, desc)
          vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
        end

        map("n", "]h", gs.next_hunk, "Next hunk")
        map("n", "[h", gs.prev_hunk, "Prev hunk")
        map("n", "<leader>hp", gs.preview_hunk, "Preview hunk")
        map("n", "<leader>hs", gs.stage_hunk, "Stage hunk")
        map("n", "<leader>hr", gs.reset_hunk, "Reset hunk")
        map("n", "<leader>hb", function()
          gs.blame_line { full = true }
        end, "Blame line (full)")
        map("n", "<leader>tb", gs.toggle_current_line_blame, "Toggle inline blame")
      end,
    },
  },

  {
    "dnlhc/glance.nvim",
    config = function()
      require("glance").setup {}
    end,
    keys = {
      { "gp", "<cmd>Glance definitions<cr>", desc = "LSP Peek definition" },
    },
  },

  {
    "ramanshrivastava/claude-complete.nvim",
    event = "InsertEnter",
    opts = {}, -- auto mode is off by default; manual trigger only via <C-g>
  },

  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown" },
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
    opts = {},
  },
}
