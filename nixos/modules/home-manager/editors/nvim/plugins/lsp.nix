{ pkgs, ... }:

{
  programs.neovim = {
    # Die 5 Sprachserver direkt aus dem Nix-Store bereitstellen
    extraPackages = with pkgs; [
      jdt-language-server        # Java (jdtls)
      csharp-ls                  # C# (csharp-ls)
      marksman                   # Markdown (marksman)
      vscode-langservers-extracted # HTML & CSS (vscode-html/css-language-server)
    ];

    plugins = [
      {
        plugin = pkgs.vimPlugins.nvim-lspconfig;
        type = "lua";
        config = ''
          local caps = require("cmp_nvim_lsp").default_capabilities()

          -- 1. JAVA (jdtls)
          vim.lsp.config("jdtls", {
            cmd = { "jdtls" },
            capabilities = caps,
          })
          vim.lsp.enable("jdtls")

          -- 2. C# (csharp_ls)
          vim.lsp.config("csharp_ls", {
            cmd = { "csharp-ls" },
            capabilities = caps,
          })
          vim.lsp.enable("csharp_ls")

          -- 3. MARKDOWN (marksman)
          vim.lsp.config("marksman", {
            cmd = { "marksman" },
            capabilities = caps,
          })
          vim.lsp.enable("marksman")

          -- 4. HTML
          vim.lsp.config("html", {
            cmd = { "vscode-html-language-server", "--stdio" },
            capabilities = caps,
          })
          vim.lsp.enable("html")

          -- 5. CSS
          vim.lsp.config("cssls", {
            cmd = { "vscode-css-language-server", "--stdio" },
            capabilities = caps,
          })
          vim.lsp.enable("cssls")
        '';
      }
    ];
  };
}
