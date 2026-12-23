{ config, lib, pkgs, ... }:

{

  programs.nixvim = {
    enable = true;

    colorschemes.base16 = {
      enable = true;
      colorscheme = "gruvbox-material-dark-medium";
    };


    opts = {
      number = true;
      relativenumber = true;
      smartindent = true;
      expandtab = true;
      shiftwidth = 2;
      tabstop = 2;
      mouse = "a";
      clipboard = "unnamedplus";
      termguicolors = true;
      wrap = true;
      breakindent = true;
      linebreak = true;
      breakindentopt = "shift:2";
    };


    plugins = {
      lualine.enable = true;
      web-devicons.enable = true;
      neo-tree.enable = true;
      nvim-autopairs.enable = true;
      gitsigns.enable = true;
      indent-blankline.enable = true;
      treesitter.enable = true;

      telescope = {
        enable = true;
        keymaps = {
          "<leader>ff" = "find_files";
          "<leader>fg" = "live_grep";
          "<leader>fb" = "buffers";
        };
      };

      orgmode = {
        enable = true;
          settings = {
            org_agenda_files = "~/org/**/*";
            org_default_notes_file = "~/org/inbox.org";
            org_todo_keywords = [ "TODO" "INPROGRESS" "|" "DONE" ];
          };
      };

      lsp = {
        enable = true;
        servers = {
          nixd.enable = true;
          lua_ls.enable = true;
          ts_ls.enable = true;

          rust_analyzer = {
            enable = true;
            installCargo = false;
            installRustc = false;
          };
        };

        keymaps.lspBuf = {
          "gd" = "definition";
          "K" = "hover";
          "<leader>ca" = "code_action";
          "<leader>rn" = "rename";
        };
      };

      cmp = {
        enable = true;

        settings = {
          autoEnableSources = true;

          sources = [
            { name = "nvim_lsp"; }
            { name = "path"; }
            { name = "buffer"; }
          ];

          mapping = {
            "<C-Space>" = "cmp.mapping.complete()";
            "<CR>" = "cmp.mapping.confirm({ select = true })";
            "<Tab>" = "cmp.mapping(cmp.mapping.select_next_item(), {'i', 's'})";
            "<S-Tab>" = "cmp.mapping(cmp.mapping.select_prev_item(), {'i', 's'})";
          };
        };
      };
    };

    extraPackages = with pkgs; [
      ripgrep
      fd
    ];
  };
}
