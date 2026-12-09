{ pkgs, ... }:

{
  home.packages = with pkgs; [
    kitty
    file-roller
    firefox
    libreoffice
    webcord
    localsend
    loupe
    prismlauncher
    audacity
    cider-2
    obsidian
    freetube
    signal-desktop
    quodlibet
    obs-studio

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
    linecast
    neovim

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
