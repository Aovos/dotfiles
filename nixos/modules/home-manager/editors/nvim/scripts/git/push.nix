{ ... }:

{
  programs.neovim.initLua = ''
    package.preload["scripts.git_scripts.git_push"] = function()
      return function()
        vim.cmd("silent !git push")

        if vim.v.shell_error == 0 then
          vim.api.nvim_echo({ { "✓ GitHub Push erfolgreich!", "DiagnosticOk" } }, true, {})
          pcall(function() require("gitsigns").refresh() end)
        else
          vim.api.nvim_echo({ { "✗ Fehler beim Push zu GitHub!", "DiagnosticError" } }, true, {})
        end
      end
    end
  '';
}
