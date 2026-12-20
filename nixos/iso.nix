# FlakeOS - ISO Installer Configuration
# Configuration for building the installation media

{ config, pkgs, lib, modulesPath, ... }:

{
  imports = [
    "${modulesPath}/installer/cd-dvd/installation-cd-graphical-calamares.nix"
  ];

  # ISO naming
  isoImage = {
    isoName = "flakeos-${config.system.nixos.label}-x86_64.iso";
    volumeID = "FLAKEOS_ISO";

    # Include memtest
    includeSystemBuildDependencies = false;

    # EFI boot
    makeEfiBootable = true;
    makeUsbBootable = true;

    # Compression
    squashfsCompression = "zstd -Xcompression-level 6";
  };

  # Boot splash
  boot.plymouth.enable = true;

  # Live user
  users.users.flakeos = {
    isNormalUser = true;
    description = "FlakeOS Live User";
    extraGroups = [ "wheel" "networkmanager" "video" "audio" ];
    initialPassword = "flakeos";
    shell = pkgs.fish;
  };

  # Auto-login for live environment
  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = "${pkgs.greetd.tuigreet}/bin/tuigreet --time --cmd Hyprland";
        user = "flakeos";
      };
      initial_session = {
        command = "Hyprland";
        user = "flakeos";
      };
    };
  };

  # Installer packages
  environment.systemPackages = with pkgs; [
    # Installer
    calamares-nixos
    calamares-nixos-extensions

    # Partitioning
    gparted
    parted

    # Utilities
    firefox
    glib  # For gsettings

    # Terminal
    alacritty
    fish

    # File manager
    nautilus

    # Text editor
    neovim

    # Network tools
    networkmanagerapplet
  ];

  # NetworkManager for easy network setup
  networking.networkmanager.enable = true;

  # Disable SSH in live environment
  services.openssh.enable = false;

  # Allow installation without password
  security.sudo.wheelNeedsPassword = false;

  # Nix settings for installer
  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    # Faster builds during installation
    max-jobs = "auto";
    cores = 0;  # Use all cores
  };

  # System label
  system.nixos.label = "flakeos-installer";
}
