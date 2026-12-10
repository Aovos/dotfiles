{ pkgs, ... }:

{
  home.packages = with pkgs; [
    wl-clipboard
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
      basename = true;
      clipboard = "external";
      colorscheme = "color";
      cursor_shape = "beam";
      divchars = "|";
      ignorecase = true;
      matchbrace = true;
      mkparents = true;
      mouse = true;
      rmtrailingws = true;
      ruler = true;
      scrollbar = false;
      statusline = true;
      syntax = true;
      tabbar = true;
      tabsize = 4;
      tabstospaces = true;
    };
  };

  # Eigene Tastenkürzel für Micro
  xdg.configFile."micro/bindings.json".text = builtins.toJSON {
    "Alt-/" = "lua:comment.comment";
    "Alt-Left" = "PreviousTab";
    "Alt-Right" = "NextTab";
    "Alt-h" = "HSplit";
    "Alt-v" = "VSplit";
    "Ctrl-ShiftZ" = "Redo";
    "Ctrl-a" = "SelectAll";
    "Ctrl-c" = "Copy";
    "Ctrl-f" = "Find";
    "Ctrl-s" = "Save";
    "Ctrl-v" = "Paste";
    "Ctrl-x" = "Cut";
    "Ctrl-z" = "Undo";
    "CtrlUnderscore" = "lua:comment.comment";
  };

  # Eigenes Farbschema
  xdg.configFile."micro/colorschemes/color.micro".text = ''
    color-link default "#BDC3C7,"
    color-link comment "#6D6D6D"
    color-link identifier "#00B5B5"
    color-link constant "#FF7F32"
    color-link statement "#FFB84D"
    color-link symbol "#FFFFFF"
    color-link preproc "#9C4DFF"
    color-link type "#40E0D0"
    color-link special "#FF66B2"
    color-link underlined "#1E3A5F"
    color-link error ",#FF3B30"
    color-link todo ",#D4E157"
    color-link statusline "#2C3E50,"
    color-link tabbar "#34495E"
    color-link line-number "#34495E"
    color-link current-line-number "#BDC3C7"
    color-link gutter-error ",#FF3B30"
    color-link gutter-warning "#FFA500"
    color-link diff-added "#27AE60"
    color-link diff-modified "#F1C40F"
    color-link diff-deleted "#C0392B"
    color-link color-column "#2C3E50"
    color-link ignore "#AAB7B8"
    color-link divider "#7F8C8D"
  '';
}
