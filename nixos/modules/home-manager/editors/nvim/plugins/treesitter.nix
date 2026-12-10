{ pkgs, ... }:

let
  treesitterWithGrammars = pkgs.vimPlugins.nvim-treesitter.withPlugins (p: [
    # Deine Kernsprachen
    p.java
    p.c_sharp

    # Deine Erweiterungen
    p.python
    p.nix
    p.yaml
    p.bash
    p.json
    p.dockerfile

    # Für Neovim-Config & Markdown
    p.lua
    p.markdown
    p.markdown_inline
    p.html
  ]);
in
{
  programs.neovim.plugins = [
    {
      plugin = treesitterWithGrammars;
      type = "lua";
      config = ''
        require("nvim-treesitter").setup({
          highlight = {
            enable = true,
            additional_vim_regex_highlighting = false,
          },
          indent = {
            enable = true,
          },
        })
      '';
    }
  ];
}
