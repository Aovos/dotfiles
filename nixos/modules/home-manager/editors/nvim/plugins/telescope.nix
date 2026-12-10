{ pkgs, ... }:

{
  programs.neovim.plugins = with pkgs.vimPlugins; [
    plenary-nvim
    nvim-web-devicons
    {
      plugin = telescope-nvim;
      type = "lua";
      config = ''
        require("telescope").setup({
          defaults = {
            preview = {
              -- Schützt den v0.12+ Core vor veralteten Funktionsaufrufen
              treesitter = false,
            },
          },
        })
      '';
    }
  ];
}
