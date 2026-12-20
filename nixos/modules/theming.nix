# FlakeOS - Theming Configuration
# Declarative theming for GTK, Qt, and system appearance

{ config, pkgs, lib, ... }:

let
  # FlakeOS default theme colors (Tokyo Night inspired)
  colors = {
    background = "#1a1b26";
    foreground = "#c0caf5";
    accent = "#7aa2f7";

    black = "#15161e";
    red = "#f7768e";
    green = "#9ece6a";
    yellow = "#e0af68";
    blue = "#7aa2f7";
    magenta = "#bb9af7";
    cyan = "#7dcfff";
    white = "#a9b1d6";

    bright_black = "#414868";
    bright_red = "#f7768e";
    bright_green = "#9ece6a";
    bright_yellow = "#e0af68";
    bright_blue = "#7aa2f7";
    bright_magenta = "#bb9af7";
    bright_cyan = "#7dcfff";
    bright_white = "#c0caf5";
  };
in
{
  # GTK theming packages
  environment.systemPackages = with pkgs; [
    # Themes
    tokyo-night-gtk
    catppuccin-gtk
    dracula-theme
    nordic

    # Icons
    papirus-icon-theme

    # Cursors
    bibata-cursors
  ];

  # System-wide GTK settings
  environment.etc = {
    "gtk-3.0/settings.ini" = {
      text = ''
        [Settings]
        gtk-theme-name=Tokyonight-Dark-BL
        gtk-icon-theme-name=Papirus-Dark
        gtk-cursor-theme-name=Bibata-Modern-Classic
        gtk-cursor-theme-size=24
        gtk-font-name=Noto Sans 11
        gtk-application-prefer-dark-theme=1
      '';
      mode = "0644";
    };

    "gtk-4.0/settings.ini" = {
      text = ''
        [Settings]
        gtk-theme-name=Tokyonight-Dark-BL
        gtk-icon-theme-name=Papirus-Dark
        gtk-cursor-theme-name=Bibata-Modern-Classic
        gtk-cursor-theme-size=24
        gtk-font-name=Noto Sans 11
        gtk-application-prefer-dark-theme=1
      '';
      mode = "0644";
    };
  };

  # Cursor theme for Wayland
  environment.sessionVariables = {
    XCURSOR_THEME = "Bibata-Modern-Classic";
    XCURSOR_SIZE = "24";
  };

  # Qt theming
  qt = {
    enable = true;
    platformTheme = "gtk2";
    style = "gtk2";
  };
}
