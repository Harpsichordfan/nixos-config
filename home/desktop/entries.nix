{ pkgs, config, ... }:

{
  xdg.desktopEntries = {
    godot = {
      name = "Godot Engine";
      exec = "/opt/godot/Godot_v4.7.1-stable_mono_linux.x86_64 %U";
      icon = "${config.home.homeDirectory}/nixos-config/assets/icons/godot.png";
      terminal = false;
      categories = [ "Development" "IDE" ];
    };
    aseprite = {
      name = "Aseprite";
      exec = "appimage-run ${config.home.homeDirectory}/.local/bin/aseprite/Aseprite.AppImage";
      icon = "${config.home.homeDirectory}/nixos-config/assets/icons/aseprite.png";
      terminal = false;
    };
    tiled = {
      name = "Tiled";
      exec = "appimage-run ${config.home.homeDirectory}/.local/bin/tiled/Tiled.AppImage";
      icon = "${config.home.homeDirectory}/nixos-config/assets/icons/aseprite.png";
      terminal = false;
    };
  };
}