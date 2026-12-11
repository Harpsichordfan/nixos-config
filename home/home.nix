{ config, pkgs, inputs, ... }:

{
  imports = [
    inputs.noctalia.homeModules.default

    ./packages.nix

    ./programs/git.nix
    ./programs/zsh.nix
    ./programs/starship.nix
    ./programs/noctalia.nix
    ./programs/vscode.nix

    ./desktop/gtk.nix
    ./desktop/cursor.nix
    ./desktop/fonts.nix
    ./desktop/entries.nix
    ./desktop/monitors.nix
  ];

  home.username = "luuk";
  home.homeDirectory = "/home/luuk";

  home.stateVersion = "26.05";

  programs.home-manager.enable = true;

  home.sessionVariables = {
    NIXOS_OZONE_WL = "1";
    DOTNET_ROOT = "${pkgs.dotnet-sdk_8}/share/dotnet";
  };
  
  xdg.enable = true;

  xdg.configFile."hypr".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nixos-config/dotfiles/hypr";
  xdg.configFile."niri".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nixos-config/dotfiles/niri";
  xdg.configFile."kitty".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nixos-config/dotfiles/kitty";
  xdg.configFile."cava".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nixos-config/dotfiles/cava";
  xdg.configFile."btop".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nixos-config/dotfiles/btop";
  xdg.configFile."nvim".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nixos-config/dotfiles/nvim";
}
