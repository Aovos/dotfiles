{ pkgs, ... }:

{
  programs.neovim.plugins = with pkgs.vimPlugins; [
    {
      plugin = gitsigns-nvim;
      type = "lua";
      config = ''
        require("gitsigns").setup({
          signs = {
            add          = { text = "┃" },
            change       = { text = "┃" },
            delete       = { text = "┃" },
            topdelete    = { text = "┃" },
            changedelete = { text = "┃" },
            untracked    = { text = "┆" },
          },

          signcolumn = true,

          watch_gitdir = {
            interval = 1000,
            follow_files = true,
          },
        })
      '';
    }
  ];
}
