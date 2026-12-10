{ ... }:

{
  programs.neovim.initLua = ''
    package.preload["scripts.smart_save"] = function()
      return function(action)
        if action == "as" then
          vim.ui.input({
            prompt = "Speichern unter (Pfad/Dateiname): ",
            completion = "file",
          }, function(input)
            if input and input ~= "" then
              vim.cmd("write " .. input)
            else
              print("Abgebrochen.")
            end
          end)
        elseif vim.api.nvim_buf_get_name(0) == "" then
          vim.ui.input({
            prompt = "Dateiname mit Endung: ",
            completion = "file",
          }, function(input)
            if input and input ~= "" then
              vim.cmd("write " .. input .. (action == "quit" and " | quit" or ""))
            else
              print("Abgebrochen.")
            end
          end)
        else
          vim.cmd(action == "quit" and "wq" or "write")
        end
      end
    end
  '';
}
