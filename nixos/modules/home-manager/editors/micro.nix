{ pkgs, lib, ... }:

{
  home.packages = with pkgs; [
    wl-clipboard
    fzf
    nil # Nix Language Server
    (makeDesktopItem {
      name = "micro-terminal";
      desktopName = "Micro Text Editor";
      exec = "alacritty -e micro %F";
      icon = "micro";
      terminal = false;
      mimeTypes = [ "text/markdown" "text/plain" ];
      categories = [ "Utility" "TextEditor" ];
    })
  ];

  home.sessionVariables = {
    EDITOR = "micro";
  };

  programs.micro = {
    enable = true;

    settings = {
      autoclose = true;
      autoindent = true;
      basename = false;
      clipboard = "external";
      colorscheme = "screenshot-ice";
      cursor_shape = "beam";
      cursorline = false; # Kein Balken über die ganze Zeile!
      diffgutter = true;  # Git-Linien links neben den Zeilennummern
      divchars = "│";
      eofnewline = true;
      ignorecase = true;
      matchbrace = true;
      mkparents = true;
      mouse = true;
      rmtrailingws = true;
      ruler = true;
      scrollbar = false;
      scrollmargin = 5;
      splitbottom = true;
      splitright = true;
      statusline = true;
      syntax = true;
      tabbar = true;
      tabsize = 4;
      tabstospaces = true;

      # Statusleiste mit gekürztem Pfad, damit rechts nichts abgeschnitten wird
      statusformatl = "     $(init.relPath) $(modified)   $(status.branch)";
      statusformatr = "$(init.ftIcon) $(opt:filetype)   $(init.scrollPos)   $(line):$(col) ";
    };
  };

  # Lua-Erweiterung für gekürzten Pfad, Sprach-Icons & Scroll-Position
  xdg.configFile."micro/init.lua".text = ''
    local micro = import("micro")

    function relPath(bp)
        local path = bp.Buf.AbsPath
        local home = os.getenv("HOME") or ""
        -- Kürzt /home/user/Git/dotfiles/ oder /home/user/ weg, genau wie in nvim
        path = path:gsub("^" .. home .. "/Git/dotfiles/", "")
        path = path:gsub("^" .. home .. "/", "~/")
        return path
    end

    function ftIcon(bp)
        local ft = bp.Buf:FileType()
        local icons = {
            nix = "",
            java = "",
            python = "",
            lua = "",
            rust = "",
            go = "",
            c = "",
            cpp = "",
            csharp = "  ",
            javascript = "",
            typescript = "",
            html = "",
            css = "",
            scss = "",
            json = "",
            yaml = "",
            toml = "",
            xml = "  ",
            markdown = "",
            sh = "",
            bash = "",
            zsh = "",
            fish = "  ",
            dockerfile = "",
            sql = "",
            php = "",
            ruby = "",
            kotlin = "",
            swift = "",
            dart = "",
            vue = "",
            svelte = ""
        }
        return icons[ft] or "  "
    end

    function scrollPos(bp)
        local line = bp.Cursor.Y + 1
        local total = bp.Buf:LinesNum()
        if line == 1 then
            return "Top"
        elseif line >= total then
            return "Bot"
        else
            return math.floor((line / total) * 100) .. "%%"
        end
    end
  '';

  # Automatische Plugin-Installation
  home.activation.installMicroPlugins = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    PATH="${pkgs.git}/bin:${pkgs.fzf}/bin:$PATH"
    ${pkgs.micro}/bin/micro -plugin install filemanager fzf lsp bounce
  '';

  # Shortcuts
  xdg.configFile."micro/bindings.json".text = builtins.toJSON {
    "Ctrl-f" = "Find";             # Textsuche im Dokument
    "Ctrl-F" = "command:fzf";      # Fuzzy File Finder (Strg + Shift + F)
    "Ctrl-e" = "command:tree";     # Dateibaum links umschalten
    "Ctrl-Space" = "Autocomplete";
    "Alt-d" = "command:definition";
    "Alt-k" = "command:hover";

    "Alt-h" = "HSplit";
    "Alt-v" = "VSplit";
    "Alt-Left" = "PreviousTab";
    "Alt-Right" = "NextTab";
    "Ctrl-w" = "Quit";

    "Alt-/" = "lua:comment.comment";
    "CtrlUnderscore" = "lua:comment.comment";
    "Ctrl-ShiftZ" = "Redo";
    "Ctrl-a" = "SelectAll";
    "Ctrl-c" = "Copy";
    "Ctrl-s" = "Save";
    "Ctrl-v" = "Paste";
    "Ctrl-x" = "Cut";
    "Ctrl-z" = "Undo";
  };

  # Farbschema exakt an deinen rechten Screenshot angepasst
  xdg.configFile."micro/colorschemes/screenshot-ice.micro".text = ''
    color-link default "#D8DEE9,"
    color-link comment "#565F89"
    color-link identifier "#C0CAF5"
    color-link constant "#7AA2F7"
    color-link statement "#7AA2F7"
    color-link symbol "#8992A7"
    color-link preproc "#7AA2F7"
    color-link type "#89B4FA"
    color-link special "#7DCFFF"
    color-link underlined "#7DCFFF"
    color-link error "bold #F7768E,"
    color-link todo "bold #E0AF68,"
    color-link statusline "#7AA2F7,"
    color-link tabbar "#A9B1D6,"

    # Ausgeblichene Zeilennummern + leuchtende aktive Zeilennummer
    color-link line-number "#3B4261,"
    color-link current-line-number "bold #7AA2F7,"

    # Git-Markierungen: Grün (neu), Blau (geändert), Rot (entfernt) ohne Hintergrundblock
    color-link diff-added "#9ECE6A,"
    color-link diff-modified "#7AA2F7,"
    color-link diff-deleted "#F7768E,"

    color-link gutter-error "#F7768E,"
    color-link gutter-warning "#E0AF68,"
    color-link color-column ",#1E222A"
    color-link ignore "#3B4261"
    color-link divider "#292E42,"
    color-link selection "#D8DEE9,#283457"
  '';
}
