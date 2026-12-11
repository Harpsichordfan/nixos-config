{ pkgs, ... }:

let
  myR = pkgs.rWrapper.override {
    packages = with pkgs.rPackages; [
      tidyverse
      ggplot2
      dplyr
      data_table
      knitr
      rmarkdown
      shiny
      devtools
    ];
  };

  myRStudio = pkgs.rstudioWrapper.override {
    packages = with pkgs.rPackages; [
      tidyverse
      ggplot2
      dplyr
      knitr
      rmarkdown
    ];
  };

in
{
  home.packages = with pkgs; [
    kitty
    file-roller
    firefox
    libreoffice
    localsend
    loupe
    prismlauncher
    obsidian
    freetube
    signal-desktop
    obs-studio
    gnome-text-editor

    wl-clipboard
    git
    pavucontrol
    brightnessctl
    playerctl
    ddcutil
    libnotify
    mpv
    unzip
    zip
    p7zip
    gzip
    appimage-run
    hyprpicker
    python3
    uv
    tree
    rclone
    neovim

    myR
    myRStudio
  
    ffmpegthumbnailer
    unar
    jq
    poppler
    fd
    ripgrep
    fzf
    zoxide
    socat
    xwayland-satellite

    yazi
    btop
    nitch
    fastfetch
    cava
    terminaltexteffects
    cmatrix

    nerd-fonts.jetbrains-mono

    dotnet-sdk_8
    omnisharp-roslyn
  ];
}
