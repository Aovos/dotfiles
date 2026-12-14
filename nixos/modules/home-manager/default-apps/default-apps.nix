{ ... }:

let
  browser = [ "firefox.desktop" ];
  editor = [ "micro-terminal.desktop" ];
  fileManager = [ "org.gnome.Nautilus.desktop" ];
  imageViewer = [ "imv.desktop" ];
  mediaPlayer = [ "mpv.desktop" ];
in
{
  xdg.mimeApps = {
    enable = true;

    defaultApplications = {
      # 🌐 Browser & Web
      "text/html" = browser;
      "x-scheme-handler/http" = browser;
      "x-scheme-handler/https" = browser;
      "x-scheme-handler/about" = browser;
      "x-scheme-handler/unknown" = browser;

      # 📧 E-Mail & Kalender
      "x-scheme-handler/mailto" = [ "thunderbird.desktop" ];
      "message/rfc822" = [ "thunderbird.desktop" ];
      "text/calendar" = [ "thunderbird.desktop" ];

      # 📁 Dateimanager
      "inode/directory" = fileManager;

      # 📄 PDF & Notizen
      "application/pdf" = [ "org.gnome.Evince.desktop" ];
      "application/x-xopp" = [ "com.github.xournalpp.xournalpp.desktop" ];
      "application/x-xoj" = [ "com.github.xournalpp.xournalpp.desktop" ];

      # 🖼️ Bilder & Grafik
      "image/png" = imageViewer;
      "image/jpeg" = imageViewer;
      "image/gif" = imageViewer;
      "image/webp" = imageViewer;
      "image/bmp" = imageViewer;
      "image/tiff" = imageViewer;
      "image/svg+xml" = [ "org.inkscape.Inkscape.desktop" ];
      "image/x-xcf" = [ "gimp.desktop" ];

      # 🎬 Video
      "video/mp4" = mediaPlayer;
      "video/x-matroska" = mediaPlayer;
      "video/webm" = mediaPlayer;
      "video/x-msvideo" = mediaPlayer;
      "video/quicktime" = mediaPlayer;

      # 🎵 Audio
      "audio/mpeg" = mediaPlayer;
      "audio/flac" = mediaPlayer;
      "audio/wav" = mediaPlayer;
      "audio/x-wav" = mediaPlayer;
      "audio/ogg" = mediaPlayer;
      "audio/mp4" = mediaPlayer;
      "audio/aac" = mediaPlayer;

      # 📝 Text & Code
      "text/plain" = editor;
      "application/x-zerosize" = editor;
      "text/markdown" = editor;
      "application/json" = editor;
      "application/x-yaml" = editor;
      "text/x-nix" = editor;
      "text/x-csharp" = editor;
      "text/x-java" = editor;

      # 📊 Office (LibreOffice)
      "application/vnd.oasis.opendocument.text" = [ "writer.desktop" ];
      "application/vnd.openxmlformats-officedocument.wordprocessingml.document" = [ "writer.desktop" ];
      "application/msword" = [ "writer.desktop" ];
      "application/vnd.oasis.opendocument.spreadsheet" = [ "calc.desktop" ];
      "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet" = [ "calc.desktop" ];
      "application/vnd.ms-excel" = [ "calc.desktop" ];
      "application/vnd.oasis.opendocument.presentation" = [ "impress.desktop" ];
      "application/vnd.openxmlformats-officedocument.presentationml.presentation" = [ "impress.desktop" ];
      "application/vnd.ms-powerpoint" = [ "impress.desktop" ];

      # 📦 Archive & Sonstiges
      "application/zip" = [ "org.gnome.FileRoller.desktop" ];
      "application/x-tar" = [ "org.gnome.FileRoller.desktop" ];
      "application/gzip" = [ "org.gnome.FileRoller.desktop" ];
      "application/x-7z-compressed" = [ "org.gnome.FileRoller.desktop" ];
      "application/x-rar" = [ "org.gnome.FileRoller.desktop" ];
      "application/x-apkg" = [ "anki.desktop" ];
    };
  };

  xdg.terminal-exec = {
    enable = true;
    settings.default = [ "alacritty.desktop" ];
  };
}
