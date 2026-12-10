{ ... }:

{
  wayland.windowManager.hyprland.settings.windowrule = [
    # Workspace 1: Web
    {
      name = "ws-1-firefox";
      "match:class" = "firefox";
      workspace = "1 silent";
    }

    # Workspace 2: Mail
    {
      name = "ws-2-thunderbird";
      "match:class" = "thunderbird";
      workspace = "2 silent";
    }
    {
      name = "ws-2-webapp";
      "match:class" = "chrome-faolnafnngnfdaknnbpnkhgohbobgegn-Default";
      workspace = "2 silent";
    }

    # Workspace 3: Chat
    {
      name = "ws-3-discord";
      "match:class" = "discord";
      workspace = "3 silent";
    }
    {
      name = "ws-3-signal";
      "match:class" = "signal";
      workspace = "3 silent";
    }
    {
      name = "ws-3-teams";
      "match:class" = "teams-for-linux";
      workspace = "3 silent";
    }

    # Workspace 4: Files
    {
      name = "ws-4-nemo";
      "match:class" = "nemo";
      workspace = "4 silent";
    }
    {
      name = "ws-4-nautilus";
      "match:class" = "org.gnome.Nautilus";
      workspace = "4 silent";
    }

    # Workspace 5: Audio
    {
      name = "ws-5-spotify";
      "match:class" = "spotify";
      workspace = "5 silent";
    }
    {
      name = "ws-5-vlc";
      "match:class" = "vlc";
      workspace = "5 silent";
    }

    # Workspace 6: AV-Editing / Recording
    {
      name = "ws-6-obs";
      "match:class" = "com.obsproject.Studio";
      workspace = "6 silent";
    }
    {
      name = "ws-6-tenacity";
      "match:class" = "tenacity";
      workspace = "6 silent";
    }

    # Workspace 7: Gaming
    {
      name = "ws-7-steam";
      "match:class" = "steam";
      workspace = "7 silent";
    }

    # Workspace 8: Coding
    {
      name = "ws-8-jetbrains";
      "match:class" = "jetbrains-idea";
      workspace = "8 silent";
    }

    # Workspace 9: Notes
    {
      name = "ws-9-anki";
      "match:class" = "anki";
      workspace = "9 silent";
    }

    # Workspace 10: Productivity
    {
      name = "ws-10-superproductivity";
      "match:class" = "superproductivity";
      workspace = "10 silent";
    }

    # Allgemeine Fixes & Optimierungen
    {
      name = "block-maximize";
      "match:class" = ".*";
      suppress_event = "maximize";
    }
    {
      name = "xwayland-menu-fix";
      "match:class" = "^$";
      "match:title" = "^$";
      "match:xwayland" = true;
      "match:float" = true;
      "match:fullscreen" = false;
      "match:pin" = false;
      no_initial_focus = true;
    }
  ];
}
