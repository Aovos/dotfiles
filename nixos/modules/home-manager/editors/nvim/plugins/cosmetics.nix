{ pkgs, ... }:

{
  programs.neovim.plugins = with pkgs.vimPlugins; [
    # 1. WHICH-KEY (Die visuelle Menü-Infrastruktur)
    {
      plugin = which-key-nvim;
      type = "lua";
      config = ''
        require("which-key").setup({
          delay = 200,
        })
      '';
    }

    # 2. INDENT-BLANKLINE (Die vertikalen Führungslinien für Code-Blöcke)
    {
      plugin = indent-blankline-nvim;
      type = "lua";
      config = ''
        vim.api.nvim_set_hl(0, "IblIndent", { fg = "#3b4252", nocombine = true })
        vim.api.nvim_set_hl(0, "IblScope",  { fg = "#5e81ac", nocombine = true })

        require("ibl").setup({
          indent = { char = "│", highlight = "IblIndent" },
          scope = {
            enabled = true,
            char = "┃",
            highlight = "IblScope",
            show_exact_scope = true,
          },
          exclude = {
            filetypes = {
              "help", "dashboard", "telescope", "notify", "toggleterm", "markdown",
            },
          },
        })
      '';
    }

    # 3. ULTIMATE-AUTOPAIR (Automatisches Schließen von Klammern und Anführungszeichen)
    {
      plugin = ultimate-autopair-nvim;
      type = "lua";
      config = ''
        require("ultimate-autopair").setup({})
      '';
    }
  ];
}
