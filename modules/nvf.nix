{
  config,
  pkgs,
  lib,
  ...
}:
{

  programs.nvf = {
    enable = true;
    settings = {
      vim = {
        vimAlias = true;
        theme = {
          enable = true;
          name = "catppuccin";
          style = "mocha";
        };
        lsp = {
          enable = true;
          formatOnSave = true;
        };

        languages = {
          nix.enable = true;
          python.enable = true;
          lua.enable = true;
          markdown.enable = true;
        };

        options = {
          number = true;
          relativenumber = true;
          mouse = "a";
          tabstop = 2;
          shiftwidth = 2;
          expandtab = true;
          smartindent = true;
          wrap = false;
          swapfile = false;
          backup = false;
          undofile = true;
          termguicolors = true;
        };
        autocomplete.nvim-cmp.enable = true;
        clipboard.enable = true;

        statusline.lualine.enable = true;
        telescope.enable = true;
      };
    };
  };
}
