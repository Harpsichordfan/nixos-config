{ pkgs, ... }:

{
  gtk = {
    enable = true;

    theme = {
      # package = pkgs.catppuccin-gtk.override {
      #   variant = "mocha";
      #   accents = [ "blue" ];
      #   size = "standard";
      #   tweaks = [ ];
      # };

      # name = "catppuccin-mocha-blue-standard";

      name = "Materia-dark";
      package = pkgs.materia-theme;
    };

    iconTheme = {
      package = pkgs.adwaita-icon-theme;
      name = "Adwaita";
    };

    font = {
      name = "JetBrainsMono Nerd Font";
      size = 10;
    };

    gtk3.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };

    gtk4.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };
  };
}