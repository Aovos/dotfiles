{ pkgs, ... }:

{
  programs.neovim = {
    # Die 3 Code-Formatter direkt aus dem Nix-Store bereitstellen
    extraPackages = with pkgs; [
      google-java-format # Java
      csharpier          # C#
      prettier           # Markdown, HTML, CSS
    ];

    plugins = [
      {
        plugin = pkgs.vimPlugins.conform-nvim;
        type = "lua";
        config = ''
          require("conform").setup({
            formatters_by_ft = {
              java = { "google-java-format" },
              cs = { "csharpier" },
              markdown = { "prettier" },
            },

            format_after_save = {
              lsp_format = "fallback",
            },
          })
        '';
      }
    ];
  };
}
