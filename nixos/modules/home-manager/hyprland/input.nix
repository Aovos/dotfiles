{ ... }:

{
  wayland.windowManager.hyprland.settings = {
    # Tastatur, Maus & Touchpad
    input = {
      kb_layout = "de";
      kb_variant = "";
      kb_model = "";
      kb_options = "";
      kb_rules = "";

      follow_mouse = 1;
      sensitivity = 0; # -1.0 bis 1.0 (0 = unverändert)

      touchpad = {
        natural_scroll = true;
        disable_while_typing = false;
      };
    };

    # Touchpad-Gesten (3-Finger-Wisch wechselt Workspace)
    gesture = [
      "3, horizontal, workspace"
    ];
  };
}
