{ config, pkgs, ... }:

let
  toggleKeyboardLayout = pkgs.writeShellApplication {
    name = "toggle-keyboard-layout";

    runtimeInputs = [
      pkgs.jq
      pkgs.libnotify
    ];

    text = ''
      CUSTOM_KEYMAP="${config.home.homeDirectory}/.config/omarchy-nix/real-prog-dvorak.xkb"

      CURRENT_KEYMAP="$(
        hyprctl getoption input:kb_file -j | jq -r '.str // ""'
      )"

      if [[ "$CURRENT_KEYMAP" == "$CUSTOM_KEYMAP" ]]; then
        hyprctl eval "$(cat <<'LUA'
hl.config({ input = { kb_file = "", kb_layout = "us", kb_variant = "" } })
LUA
        )"

        ACTUAL_LAYOUT="$(hyprctl getoption input:kb_layout -j | jq -r '.str // ""')"

        if [[ "$ACTUAL_LAYOUT" != "us" ]]; then
          notify-send "Keyboard Layout" "Failed to switch to US QWERTY"
          exit 1
        fi

        notify-send "Keyboard Layout" "Switched to US QWERTY"

      elif [[ -z "$CURRENT_KEYMAP" ]]; then
        hyprctl eval "$(cat <<LUA
hl.config({ input = { kb_file = "$CUSTOM_KEYMAP", kb_layout = "", kb_variant = "" } })
LUA
        )"

        ACTUAL_KEYMAP="$(hyprctl getoption input:kb_file -j | jq -r '.str // ""')"

        if [[ "$ACTUAL_KEYMAP" != "$CUSTOM_KEYMAP" ]]; then
          notify-send "Keyboard Layout" "Failed to switch to Real Programmer Dvorak"
          exit 1
        fi

        notify-send "Keyboard Layout" "Switched to Real Programmer Dvorak"

      else
        notify-send "Keyboard Layout" "Unknown layout: $CURRENT_KEYMAP"
        exit 1
      fi
    '';
  };
in
{
  home.packages = [
    toggleKeyboardLayout
  ];

  home.file.".config/hypr/bindings.lua".source =
    ./hyprland/bindings.lua;

  home.file.".config/hypr/looknfeel.lua".source =
    ./hyprland/looknfeel.lua;

  home.file.".config/hypr/input.lua".source =
    ./hyprland/input.lua;
}
