{ ... }:

let
  # Hilfsfunktion für die Workspace-Schleife (1–9 und 0 -> 10)
  workspaceBinds = builtins.concatLists (
    builtins.genList (i:
      let
        ws = toString (i + 1);
        key = if i == 9 then "0" else ws;
      in
      [
        "$mainMod, ${key}, workspace, ${ws}"
        "$mainMod SHIFT, ${key}, movetoworkspace, ${ws}"
      ]
    ) 10
  );
in
{
  wayland.windowManager.hyprland.settings = {
    "$mainMod" = "SUPER";

    # Standard-Tastenkombinationen
    bind = [
      # Mausrad-Navigation in den Workspaces
      "$mainMod, mouse_up, workspace, e-1"
      "$mainMod, mouse_down, workspace, e+1"

      # Apps und System-Aktionen
      "$mainMod, Return, exec, $terminal"
      "$mainMod, R, exec, $menu"
      "$mainMod, Q, killactive"
      "$mainMod, F, togglefloating"
      "$mainMod, V, fullscreen"
      "$mainMod, L, exec, hyprlock"
      "$mainMod, B, exec, dunstify -u normal -a \"System\" \"Battery\" \"$(cat /sys/class/power_supply/BAT0/capacity)% ($(cat /sys/class/power_supply/BAT0/status))\" -h string:x-dunst-stack-tag:battery"
      "$mainMod, T, exec, dunstify -u normal -a \"System\" \"Time & Date\" \"$(date +'󰔟 %H:%M\\n\\n KW %V\\n%A, %d.%m.%Y')\" -h string:x-dunst-stack-tag:time_date"
      "$mainMod, E, exec, ~/Scripts/Power_profiles/rofi-power-profiles.sh"
      "$mainMod, W, exec, rofi-network-manager"
      "$mainMod, M, exec, missioncenter"
      "$mainMod, N, exec, $terminal -e nvim"
      "$mainMod, D, exec, $terminal -e sh -c 'cd ~/Git/dotfiles && nvim'"
      "$mainMod, period, exec, rofimoji --action type"
      "$mainMod, Escape, exec, ~/Scripts/Powermenu/powermenu.sh"

      # Floating & Pinning kombiniert auf Taste P
      "$mainMod, P, setfloating"
      "$mainMod, P, pin"

      # Code-Lese-Modus (Resize + Zentrieren) auf Taste C
      "$mainMod, C, resizeactive, exact 1600 1020"
      "$mainMod, C, centerwindow"

      # Screenshots
      ", Print, exec, grim -g \"$(slurp)\" - | tee ~/Desktop/screenshot_$(date +%Y-%m-%d_%H-%M-%S).png | wl-copy"
      "SHIFT, Print, exec, grim -g \"$(slurp)\" - | satty -f - --copy-command wl-copy -o ~/Desktop/screenshot_$(date +%Y-%m-%d_%H-%M-%S).png"

      # Fenster-Fokus verschieben (Pfeiltasten)
      "$mainMod, left, movefocus, l"
      "$mainMod, right, movefocus, r"
      "$mainMod, up, movefocus, u"
      "$mainMod, down, movefocus, d"

      # Fenster physisch verschieben (Pfeiltasten)
      "$mainMod SHIFT, left, swapwindow, l"
      "$mainMod SHIFT, right, swapwindow, r"
      "$mainMod SHIFT, up, swapwindow, u"
      "$mainMod SHIFT, down, swapwindow, d"

      # Spezial-Workspace (Scratchpad)
      "$mainMod, plus, togglespecialworkspace, magic"
      "$mainMod SHIFT, plus, movetoworkspace, special:magic"
    ] ++ workspaceBinds;

    # Fenster mit der Maus bewegen und vergrößern
    bindm = [
      "$mainMod, mouse:272, movewindow"
      "$mainMod SHIFT, mouse:272, resizewindow"
    ];

    # Multimedia- & Helligkeitstasten (repeating + auch im Sperrbildschirm aktiv)
    bindel = [
      ", XF86AudioRaiseVolume, exec, wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+ && if wpctl get-volume @DEFAULT_AUDIO_SINK@ | grep -q '[MUTED]'; then dunstify -h string:x-dunst-stack-tag:volume -h int:value:$(wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{print int($2 * 100)}') \"Volume Up (Muted)\"; else dunstify -h string:x-dunst-stack-tag:volume -h int:value:$(wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{print int($2 * 100)}') \"Volume Up\"; fi"
      ", XF86AudioLowerVolume, exec, wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%- && if wpctl get-volume @DEFAULT_AUDIO_SINK@ | grep -q '[MUTED]'; then dunstify -h string:x-dunst-stack-tag:volume -h int:value:$(wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{print int($2 * 100)}') \"Volume Down (Muted)\"; else dunstify -h string:x-dunst-stack-tag:volume -h int:value:$(wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{print int($2 * 100)}') \"Volume Down\"; fi"
      ", XF86AudioMute, exec, wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle && if wpctl get-volume @DEFAULT_AUDIO_SINK@ | grep -q '[MUTED]'; then dunstify -h string:x-dunst-stack-tag:volume -h int:value:0 \"Muted\"; else dunstify -h string:x-dunst-stack-tag:volume -h int:value:$(wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{print int($2 * 100)}') \"Unmuted\"; fi"
      ", XF86AudioMicMute, exec, wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"
      ", XF86MonBrightnessUp, exec, brightnessctl -e4 -n2 set 5%+ && dunstify -h string:x-dunst-stack-tag:brightness -h int:value:$(brightnessctl -m | awk -F, '{print int($4)}') \"Brightness Up\""
      ", XF86MonBrightnessDown, exec, brightnessctl -e4 -n2 set 5%- && dunstify -h string:x-dunst-stack-tag:brightness -h int:value:$(brightnessctl -m | awk -F, '{print int($4)}') \"Brightness Down\""
    ];

    # Medien-Steuerung (auch im Sperrbildschirm aktiv)
    bindl = [
      ", XF86AudioNext, exec, playerctl next"
      ", XF86AudioPause, exec, playerctl play-pause"
      ", XF86AudioPlay, exec, playerctl play-pause"
      ", XF86AudioPrev, exec, playerctl previous"
    ];
  };
}
