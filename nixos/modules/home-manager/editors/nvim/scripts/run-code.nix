{ ... }:

{
  programs.neovim.initLua = ''
    package.preload["scripts.run_code"] = function()
      return function()
        -- Automatisches Speichern, falls die Datei modifiziert wurde
        if vim.bo.modified then
          vim.cmd("write")
        end

        -- Zuweisung der passenden Ausführbefehle für die jeweilige Sprache
        local ext_map = {
          java = "java " .. vim.fn.shellescape(vim.fn.expand("%:t")),
          cs   = "dotnet run",
          lua  = "lua " .. vim.fn.shellescape(vim.fn.expand("%:t")),
          sh   = "bash " .. vim.fn.shellescape(vim.fn.expand("%:t")),
        }

        local filetype = vim.bo.filetype

        -- Abbrechen, falls die Sprache nicht unterstützt wird
        if not ext_map[filetype] then
          print("Kein Runner für '" .. filetype .. "' definiert.")
          return
        end

        -- Befehl und Pfad vorbereiten
        local dir = vim.fn.shellescape(vim.fn.expand("%:p:h"))
        local cmd = "cd " .. dir .. " && " .. ext_map[filetype]

        -- 1. Neuen Split unten öffnen (Höhe 12)
        vim.cmd("botright 12split")

        -- 2. Scratch-Buffer erstellen (wird beim Schließen automatisch gelöscht)
        local buf = vim.api.nvim_create_buf(false, true)
        vim.api.nvim_buf_set_option(buf, "bufhidden", "wipe")
        vim.api.nvim_win_set_buf(0, buf)

        -- 3. Terminal starten & in den Terminal-Modus wechseln
        vim.fn.termopen(cmd)
        vim.cmd("startinsert")
      end
    end
  '';
}
