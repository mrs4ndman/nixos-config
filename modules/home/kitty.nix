{ pkgs, ... }:

{
  programs.kitty = {
    enable = true;
    shellIntegration.mode = "no-cursor";

    # Replaces: font_family, font_size, bold_font, italic_font, bold_italic_font
    font = {
      name = "JetBrainsMono Nerd Font"; # Note: Nixpkgs Nerd Fonts use "JetBrainsMono Nerd Font"
      package = pkgs.nerd-fonts.jetbrains-mono;
      size = 11.0;
    };

    # Maps directly to your active kitty.conf directives
    settings = {
      # Cursor
      cursor_shape = "block";
      cursor_blink_interval = 0;

      # Scrollback & Mouse
      scrollback_lines = 10000;
      mouse_hide_wait = "10.0";
      detect_urls = true;
      strip_trailing_spaces = "smart";
      focus_follows_mouse = true;

      # Bell & Window
      enable_audio_bell = false;
      window_padding_width = 5;
      hide_window_decorations = true;

      # Opacity & Tinting
      background_opacity = "0.84";
      background_tint = "0.7";
      dim_opacity = "0.75";

      # Advanced
      shell = "bash";
      editor = "nvim";
    };

    # Replaces: map ctrl+shift+0 change_font_size all 0
    keybindings = {
      "ctrl+shift+0" = "change_font_size all 0";
    };
  };
}
