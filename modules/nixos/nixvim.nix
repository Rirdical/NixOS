{ inputs, ... }:
let
  # Shared Nixvim config, used by both the NixOS module and `nix run`
  nixvimConfig = { pkgs, ... }: {
    performance.byteCompileLua.enable = true;

    # ---------------------------------------------------------------- Globals
    globals = {
      mapleader = " ";
      maplocalleader = " ";
    };
    plugins.lazygit.enable = true;

    # ---------------------------------------------------------------- Options
    opts = {
      number = true;
      relativenumber = true;
      cursorline = true;
      signcolumn = "yes";
      scrolloff = 8;
      wrap = false;
      termguicolors = true;
      mouse = "a";
      showmode = false; # lualine shows it
      clipboard = "unnamedplus";

      # Indentation
      expandtab = true;
      shiftwidth = 2;
      tabstop = 2;
      smartindent = true;

      # Search
      ignorecase = true;
      smartcase = true;
      hlsearch = true;
      incsearch = true;

      # Splits
      splitright = true;
      splitbelow = true;

      # Persistence / responsiveness
      undofile = true;
      swapfile = false;
      updatetime = 250;
      timeoutlen = 300;

      # Whitespace display
      list = true;
      listchars = {
        tab = "» ";
        trail = "·";
        nbsp = "␣";
      };
    };
    # ------------------------------------------------------------ Now, let me be clear
    highlight = {
      TelescopeNormal.bg = "none";
      TelescopeBorder.bg = "none";
      TelescopePromptNormal.bg = "none";
      TelescopeResultsNormal.bg = "none";
      TelescopePreviewNormal.bg = "none";
      WhichKeyFloat.bg = "none";
      OilNormal.bg = "none";
      BlinkCmpMenu.bg = "none";
      BlinkCmpDoc.bg = "none";
    };

    # ------------------------------------------------------------ Colorscheme
    extraPlugins = [ pkgs.vimPlugins.eldritch-nvim ];
    extraConfigLua = ''
          if vim.env.SSH_TTY then
            local osc52 = require('vim.ui.clipboard.osc52')
            vim.g.clipboard = {
              name = 'OSC 52',
              copy = {
                ['+'] = osc52.copy('+'),
                ['*'] = osc52.copy('*'),
              },
              -- Many terminals block OSC52 reads, so paste from the unnamed register instead
              paste = {
                ['+'] = function() return { vim.fn.split(vim.fn.getreg(""), "\n"), vim.fn.getregtype("") } end,
                ['*'] = function() return { vim.fn.split(vim.fn.getreg(""), "\n"), vim.fn.getregtype("") } end,
              },
            }
          end
              require("eldritch").setup({
        transparent = true,   -- transparent background
        terminal_colors = true,
        styles = {
          sidebars = "transparent",
          floats = "transparent",
        },
      })
      vim.cmd.colorscheme("eldritch")
    '';

    # ------------------------------------------------------------ Diagnostics
    diagnostic.settings = {
      virtual_text = true;
      severity_sort = true;
      update_in_insert = false;
      float.border = "rounded";
    };

    # ---------------------------------------------------------------- Keymaps
    keymaps = [
      {
        mode = "n";
        key = "<leader>gg";
        action = "<cmd>LazyGit<cr>";
        options.desc = "LazyGit";
      }
      # Clear search highlight
      {
        mode = "n";
        key = "<Esc>";
        action = "<cmd>nohlsearch<CR>";
      }

      # Window navigation
      {
        mode = "n";
        key = "<C-h>";
        action = "<C-w>h";
        options.desc = "Window left";
      }
      {
        mode = "n";
        key = "<C-j>";
        action = "<C-w>j";
        options.desc = "Window down";
      }
      {
        mode = "n";
        key = "<C-k>";
        action = "<C-w>k";
        options.desc = "Window up";
      }
      {
        mode = "n";
        key = "<C-l>";
        action = "<C-w>l";
        options.desc = "Window right";
      }

      # Buffers
      {
        mode = "n";
        key = "<S-h>";
        action = "<cmd>bprevious<CR>";
        options.desc = "Previous buffer";
      }
      {
        mode = "n";
        key = "<S-l>";
        action = "<cmd>bnext<CR>";
        options.desc = "Next buffer";
      }
      {
        mode = "n";
        key = "<leader>bd";
        action = "<cmd>bdelete<CR>";
        options.desc = "Delete buffer";
      }

      # Keep selection when indenting
      {
        mode = "v";
        key = "<";
        action = "<gv";
      }
      {
        mode = "v";
        key = ">";
        action = ">gv";
      }

      # Move selected lines
      {
        mode = "v";
        key = "J";
        action = ":m '>+1<CR>gv=gv";
        options.silent = true;
      }
      {
        mode = "v";
        key = "K";
        action = ":m '<-2<CR>gv=gv";
        options.silent = true;
      }

      # Save / quit
      {
        mode = "n";
        key = "<leader>w";
        action = "<cmd>w<CR>";
        options.desc = "Save";
      }
      {
        mode = "n";
        key = "<leader>q";
        action = "<cmd>q<CR>";
        options.desc = "Quit";
      }

      # File explorer
      {
        mode = "n";
        key = "<leader>e";
        action = "<cmd>Neotree toggle<CR>";
        options.desc = "File explorer";
      }

      # Formatting
      {
        mode = [
          "n"
          "v"
        ];
        key = "<leader>cf";
        action.__raw = "function() require('conform').format({ async = true, lsp_format = 'fallback' }) end";
        options.desc = "Format";
      }

      # Diagnostics list
      {
        mode = "n";
        key = "<leader>d";
        action = "<cmd>lua vim.diagnostic.open_float()<CR>";
        options.desc = "Line diagnostics";
      }
    ];

    # --------------------------------------------------------------- Autocmds
    autoCmd = [
      {
        event = "TextYankPost";
        desc = "Highlight on yank";
        callback.__raw = "function() (vim.hl or vim.highlight).on_yank() end";
      }
    ];

    # ---------------------------------------------------------------- Plugins
    plugins = {
      transparent.enable = true;
      web-devicons.enable = true;

      # UI
      lualine.enable = true;
      bufferline.enable = true;
      which-key.enable = true;
      indent-blankline.enable = true;
      gitsigns.enable = true;
      todo-comments.enable = true;
      neo-tree.enable = true;

      # Editing
      nvim-autopairs.enable = true;
      nvim-surround.enable = true;
      comment.enable = true;
      flash.enable = true;

      # Fuzzy finder
      telescope = {
        enable = true;
        extensions.fzf-native.enable = true;
        keymaps = {
          "<leader>ff" = {
            action = "find_files";
            options.desc = "Find files";
          };
          "<leader>fg" = {
            action = "live_grep";
            options.desc = "Grep";
          };
          "<leader>fb" = {
            action = "buffers";
            options.desc = "Buffers";
          };
          "<leader>fh" = {
            action = "help_tags";
            options.desc = "Help";
          };
          "<leader>fr" = {
            action = "oldfiles";
            options.desc = "Recent files";
          };
          "<leader>fd" = {
            action = "diagnostics";
            options.desc = "Diagnostics";
          };
        };
      };

      # Syntax
      treesitter = {
        enable = true;
        settings = {
          highlight.enable = true;
          indent.enable = true;
        };
      };

      # LSP
      lsp = {
        enable = true;
        servers = {
          nixd.enable = true;
          lua_ls.enable = true;
          pyright.enable = true;
          ts_ls.enable = true;
          bashls.enable = true;
          jsonls.enable = true;
          yamlls.enable = true;
          marksman.enable = true;
          clangd.enable = true;
          gopls.enable = true;
          rust_analyzer = {
            enable = true;
            installCargo = false;
            installRustc = false;
          };
        };
        keymaps = {
          lspBuf = {
            K = "hover";
            gd = "definition";
            gD = "declaration";
            gr = "references";
            gI = "implementation";
            "<leader>rn" = "rename";
            "<leader>ca" = "code_action";
          };
          diagnostic = {
            "[d" = "goto_prev";
            "]d" = "goto_next";
          };
        };
      };

      # Completion
      blink-cmp = {
        enable = true;
        settings = {
          keymap.preset = "super-tab";
          completion.documentation.auto_show = true;
          signature.enabled = true;
        };
      };

      # Formatting
      conform-nvim = {
        enable = true;
        settings = {
          formatters_by_ft = {
            nix = [ "nixfmt" ];
            lua = [ "stylua" ];
            python = [ "ruff_format" ];
            javascript = [ "prettierd" ];
            typescript = [ "prettierd" ];
            json = [ "prettierd" ];
            yaml = [ "prettierd" ];
            markdown = [ "prettierd" ];
            sh = [ "shfmt" ];
          };
          format_on_save = {
            timeout_ms = 500;
            lsp_format = "fallback";
          };
        };
      };
    };

    # Tools the plugins shell out to (bundled into the nvim wrapper's PATH)
    extraPackages =
      with pkgs;
      [
        ripgrep
        fd
        git
        nixfmt
        stylua
        ruff
        prettierd
        shfmt
      ]
      ++ lib.optionals pkgs.stdenv.hostPlatform.isLinux [
        wl-clipboard
        xclip
      ];
  };
in
{
  # NixOS feature: system-wide Neovim via Nixvim
  flake.modules.nixos.nixvim = { ... }: {
    imports = [ inputs.nixvim.nixosModules.nixvim ];

    programs.nixvim = {
      enable = true;
      defaultEditor = true;
      viAlias = true;
      vimAlias = true;
      imports = [ nixvimConfig ];
      nixpkgs.source = inputs.nixpkgs;
    };
  };

  # Standalone package: `nix run .#nixvim`
  perSystem = { system, ... }: {
    packages.nixvim = inputs.nixvim.legacyPackages.${system}.makeNixvimWithModule {
      module = {
        imports = [ nixvimConfig ];
        nixpkgs.source = inputs.nixpkgs;
      };
    };
  };
}
