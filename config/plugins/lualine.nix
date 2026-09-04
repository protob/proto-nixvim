{
  plugins.lualine = {
    enable = true;
    settings = {
      options = {
        globalstatus = true;
        # lualine key is snake_case; `settings` is passed through verbatim, so
        # `disabledFiletypes` was an unknown key and alpha was never excluded.
        disabled_filetypes = {
          statusline = [ "alpha" ];
        };
        # catppuccin 2.0.0 renamed its lualine themes. There is no plain
        # "catppuccin" any more - it is "catppuccin-nvim" (follows the active
        # flavour) or catppuccin-{mocha,latte,frappe,macchiato}.
        theme = "catppuccin-nvim";
      };
      # `extensions` is a TOP-LEVEL lualine key, not an `options` sub-key.
      # Nested under options it was silently ignored and neither extension loaded.
      extensions = [
        "neo-tree"
        "toggleterm"
      ];
      sections = {
        lualine_a = [
          {
            __unkeyed-1 = "mode";
            icon = "";
          }
        ];
        lualine_b = [
          {
            __unkeyed-1 = "branch";
            icon = "";
          }
          {
            __unkeyed-1 = "diff";
            symbols = {
              added = " ";
              modified = " ";
              removed = " ";
            };
          }
        ];
        lualine_c = [
          {
            __unkeyed-1 = "diagnostics";
            sources = [ "nvim_lsp" ];
            symbols = {
              error = " ";
              warn = " ";
              info = " ";
              hint = "󰝶 ";
            };
          }
          {
            __unkeyed-1 = "filetype";
            icon_only = true;
            separator = "";
            padding = {
              left = 1;
              right = 0;
            };
          }
          {
            __unkeyed-1 = "filename";
            path = 1;
          }
        ];
        lualine_x = [
          "encoding"
          "fileformat"
        ];
        lualine_y = [
          "progress"
        ];
        lualine_z = [
          "location"
        ];
      };
    };
  };
}
