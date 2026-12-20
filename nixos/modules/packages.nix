# FlakeOS - Package Configuration
# Core packages included in every FlakeOS installation

{ config, pkgs, lib, ... }:

{
  environment.systemPackages = with pkgs; [
    # === Core System ===
    coreutils
    util-linux
    pciutils
    usbutils
    lshw
    dmidecode

    # === Shell & Terminal ===
    fish
    starship
    alacritty
    kitty
    tmux
    zellij

    # === File Management ===
    file
    tree
    eza          # Modern ls
    bat          # Modern cat
    fd           # Modern find
    ripgrep      # Modern grep
    fzf          # Fuzzy finder
    yazi         # Terminal file manager

    # === Text Editors ===
    neovim
    helix

    # === Development ===
    git
    gh           # GitHub CLI
    lazygit
    delta        # Git diff viewer
    jq
    yq
    httpie
    curl
    wget

    # === System Monitoring ===
    btop
    htop
    nvtop        # GPU monitoring
    bandwhich    # Network monitoring

    # === Networking ===
    networkmanager
    networkmanagerapplet
    iwd
    wirelesstools
    iproute2
    nmap
    dig

    # === Audio ===
    pipewire
    wireplumber
    pavucontrol
    pamixer
    playerctl

    # === Wayland & Desktop ===
    hyprland
    waybar
    wofi
    rofi-wayland
    dunst
    libnotify
    swww         # Wallpaper daemon
    hyprpaper
    grim         # Screenshot
    slurp        # Region selection
    wl-clipboard
    cliphist     # Clipboard history

    # === Theming ===
    gtk3
    gtk4
    qt5.qtwayland
    qt6.qtwayland
    libsForQt5.qt5ct
    nwg-look

    # === Applications ===
    firefox
    chromium
    thunderbird

    # === Media ===
    mpv
    imv          # Image viewer
    ffmpeg

    # === Utilities ===
    unzip
    zip
    p7zip
    gzip
    xz

    # === Security ===
    gnupg
    pass
    keepassxc

    # === Misc ===
    brightnessctl
    wlsunset     # Night light
    polkit
    polkit_gnome
  ];

  # Fonts
  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-cjk
    noto-fonts-emoji
    liberation_ttf
    fira-code
    fira-code-symbols
    mplus-outline-fonts.githubRelease
    dina-font
    proggyfonts
    (nerdfonts.override { fonts = [ "FiraCode" "DroidSansMono" "JetBrainsMono" ]; })
  ];
}
