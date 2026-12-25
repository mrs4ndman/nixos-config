{ config, pkgs, ... }:

{
  # 1. Atajos de teclado en SwayWM
  wayland.windowManager.sway.config.keybindings = let
    modifier = config.wayland.windowManager.sway.config.modifier;
  in pkgs.lib.mkOptionDefault {
    # Tecla dedicada ROG -> Abre ROG Control Center
    "XF86Launch1" = "exec rog-control-center";

    # Fn + F5 (Ventilador) -> Cicla entre Quiet, Balanced y Performance
    "XF86Launch4" = "exec asusctl profile next && pkill -RTMIN+8 waybar";

    # Fn + F2 / F3 -> Brillo del teclado RGB
    "XF86KbdBrightnessDown" = "exec asusctl -p";
    "XF86KbdBrightnessUp" = "exec asusctl -n";

    # Fn + F4 (Aura) -> Cambia modo de iluminación RGB
    "XF86Launch3" = "exec asusctl led-mode -n";
  };
}
