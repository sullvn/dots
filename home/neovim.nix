{ pkgs, ... }:
{
  programs.nixvim = {
    enable = true;
    defaultEditor = true;
    vimdiffAlias = true;
    luaLoader.enable = true;

    nixpkgs.useGlobalPackages = true;

    colorschemes.nightfox = {
      enable = true;

      # When building this plugin, Nix checks that each of its Lua files loads
      # in Neovim without errors. The file below fails that check on Neovim
      # 0.13, so leave it out. It's still installed, but the plugin only loads
      # it when running in Vim, not Neovim.
      package = pkgs.vimPlugins.nightfox-nvim.overrideAttrs {
        nvimSkipModules = [ "nightfox.lib.vim.init" ];
      };
      flavor = "nordfox";
      settings.options.transparent = true;
    };

    extraConfigLua = ''
      vim.opt.foldlevel = 99;
      vim.opt.showmatch = true;
      vim.opt.ignorecase = true;
      vim.opt.smartcase = true;
      vim.opt.hlsearch = true;
      vim.opt.incsearch = true;
      vim.opt.tabstop = 2;
      vim.opt.softtabstop = 2;
      vim.opt.expandtab = true;
      vim.opt.smarttab = true;
      vim.opt.shiftwidth = 0;
      vim.opt.shiftround = true;
      vim.opt.autoindent = true;
      vim.opt.smartindent = true;
      vim.opt.number = true;
      vim.opt.mouse = "a";
      vim.opt.cursorline = true;
      vim.opt.ttyfast = true;

      vim.opt.list = true;
      vim.opt.listchars = {
        tab = '» ',
        extends = '›',
        precedes = '‹',
        nbsp = '·',
        trail = '·',
      };
    '';

    diagnostic.settings = {
      virtual_lines.current_line = true;
      signs.text = {
        "__rawKey__vim.diagnostic.severity.ERROR" = "▎";
        "__rawKey__vim.diagnostic.severity.WARN" = "▎";
        "__rawKey__vim.diagnostic.severity.INFO" = "▎";
        "__rawKey__vim.diagnostic.severity.HINT" = "▎";
      };
    };

    plugins = {
      lsp = {
        enable = true;
        inlayHints = true;

        servers = {
          astro.enable = true;
          nixd = {
            enable = true;

            # nixd 2.9.4 doesn't compile with LLVM 22 or later. Remove this once
            # nixpkgs has a release with the fix:
            # https://github.com/nix-community/nixd/pull/949
            package = pkgs.nixd.override { llvmPackages = pkgs.llvmPackages_21; };
          };
          tsc = {
            enable = true;
            extraOptions.init_options.runExternalCode = true;
          };
          rust_analyzer = {
            enable = true;
            package = null;
            installCargo = false;
            installRustc = false;
            settings = {
              check.command = "clippy";
              cargo.targetDir = true;
              # Noisy with code for multiple build targets
              diagnostics.disabled = [ "inactive_code" ];
            };
          };
          svelte.enable = true;
        };
      };

      cmp = {
        enable = true;
        autoEnableSources = true;
        settings.sources = [
          { name = "nvim_lsp"; }
        ];
        settings.mapping.__raw = ''
          cmp.mapping.preset.insert({
            ['<C-Space>'] = cmp.mapping.complete(),
            ['<CR>'] = cmp.mapping.confirm({ select = false }),
          })
        '';
      };

      treesitter = {
        enable = true;
        folding.enable = true;
        settings = {
          highlight.enable = true;
          indent.enable = true;
        };
        grammarPackages = with pkgs.vimPlugins.nvim-treesitter.builtGrammars; [
          astro
          bash
          css
          fish
          html
          http
          javascript
          json
          markdown
          markdown_inline
          nix
          rust
          svelte
          typescript
        ];
      };

      telescope = {
        enable = true;
        keymaps = {
          "<leader>ff" = {
            action = "find_files";
            options = {
              desc = "Telescope find files";
            };
          };
          "<leader>fg" = {
            action = "live_grep";
            options = {
              desc = "Telescope live grep";
            };
          };
          "<leader>fd" = {
            action = "diagnostics";
            options = {
              desc = "Telescope diagnostics";
            };
          };
          "<leader>fr" = {
            action = "lsp_references";
            options = {
              desc = "Telescope LSP references";
            };
          };
          "<leader>fi" = {
            action = "lsp_implementations";
            options = {
              desc = "Telescope implementations";
            };
          };
        };
        settings = {
          defaults = {
            layout_strategy = "flex";
            layout_config = {
              height = 0.95;
              width = 0.95;
              flex = {
                flip_columns = 130;
              };
            };
          };
        };
      };

      nvim-tree = {
        enable = true;
        openOnSetup = true;
      };

      mini = {
        enable = true;
        mockDevIcons = true;
        modules.icons = {
          style = "ascii";
        };
      };

      lualine = {
        enable = true;
      };

      codecompanion = {
        enable = true;
        settings.strategies = {
          agent.adapter = "anthropic";
          chat.adapter = "anthropic";
          inline.adapter = "anthropic";
        };
      };
    };
  };
}
