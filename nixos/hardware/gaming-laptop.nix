# FlakeOS - Gaming Laptop Hardware Support
# Comprehensive support for gaming laptops:
# - NVIDIA hybrid graphics (Intel + NVIDIA)
# - Razer peripherals (mice, keyboards)
# - Acer Nitro/Predator features (Nitro button, fan control)
# - Gaming optimizations

{ config, lib, pkgs, ... }:

{
  # ==========================================
  # NVIDIA Hybrid Graphics (Intel + NVIDIA)
  # ==========================================

  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = true;
    powerManagement.finegrained = true;
    open = true;
    nvidiaSettings = true;

    prime = {
      offload = {
        enable = true;
        enableOffloadCmd = true;
      };
      # Default bus IDs - override in hardware-configuration.nix if different
      intelBusId = "PCI:0:2:0";
      nvidiaBusId = "PCI:1:0:0";
    };

    package = config.boot.kernelPackages.nvidiaPackages.latest;
  };

  hardware.opengl = {
    enable = true;
    driSupport = true;
    driSupport32Bit = true;
    extraPackages = with pkgs; [
      intel-media-driver
      vaapiIntel
      vaapiVdpau
      libvdpau-va-gl
      nvidia-vaapi-driver
      mesa
    ];
    extraPackages32 = with pkgs.pkgsi686Linux; [
      intel-media-driver
      vaapiIntel
      vaapiVdpau
      libvdpau-va-gl
    ];
  };

  # ==========================================
  # Razer Peripherals Support
  # ==========================================

  hardware.openrazer = {
    enable = true;
    users = [ "flakeos" ];
    # Devices auto-detected
  };

  # Razer packages
  environment.systemPackages = with pkgs; [
    openrazer-daemon
    razergenie          # GUI for Razer devices
    polychromatic       # Alternative Razer GUI
  ];

  services.udev.packages = [ pkgs.openrazer-daemon ];

  # ==========================================
  # Acer Nitro/Predator Support
  # ==========================================

  # Power profiles for Nitro button
  services.power-profiles-daemon.enable = false;  # Use our custom solution

  # Platform profile control (for Nitro button)
  boot.kernelParams = [
    # Enable platform profile interface
    "acpi_osi=Linux"
  ];

  # Allow users to change power profile without sudo
  security.sudo.extraRules = [
    {
      groups = [ "wheel" ];
      commands = [
        {
          command = "/usr/bin/tee /sys/firmware/acpi/platform_profile";
          options = [ "NOPASSWD" ];
        }
      ];
    }
  ];

  # Nitro button toggle script
  environment.etc."flakeos/bin/flakeos-toggle-performance" = {
    mode = "0755";
    text = ''
      #!/bin/bash
      # Toggle power profiles for Acer Nitro laptops
      PROFILE_PATH="/sys/firmware/acpi/platform_profile"
      CURRENT=$(cat "$PROFILE_PATH" 2>/dev/null)

      case "$CURRENT" in
        "performance")
          echo "balanced" | sudo tee "$PROFILE_PATH" >/dev/null
          notify-send "🌿 Balanced Mode" "Switched to balanced"
          ;;
        "balanced"|"balanced-performance")
          echo "performance" | sudo tee "$PROFILE_PATH" >/dev/null
          notify-send "🔥 Performance Mode" "Max performance enabled"
          ;;
        *)
          echo "performance" | sudo tee "$PROFILE_PATH" >/dev/null
          notify-send "🔥 Performance Mode" "Performance activated"
          ;;
      esac
    '';
  };

  # ==========================================
  # Gaming Optimizations
  # ==========================================

  programs.gamemode = {
    enable = true;
    settings = {
      general = {
        renice = 10;
      };
      gpu = {
        apply_gpu_optimisations = "accept-responsibility";
        gpu_device = 1;  # NVIDIA GPU
      };
      custom = {
        start = "${pkgs.libnotify}/bin/notify-send 'GameMode' 'Started'";
        end = "${pkgs.libnotify}/bin/notify-send 'GameMode' 'Ended'";
      };
    };
  };

  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
  };

  hardware.steam-hardware.enable = true;

  # Gaming packages
  environment.systemPackages = with pkgs; [
    # NVIDIA tools
    nvtopPackages.nvidia
    nvidia-system-monitor-qt

    # Gaming
    mangohud
    gamemode
    lutris
    heroic
    protonup-qt

    # Vulkan
    vulkan-tools
    vulkan-loader
    vulkan-validation-layers

    # Wine
    wineWowPackages.staging
    winetricks

    # Controllers
    antimicrox

    # Performance monitoring
    btop
    s-tui
    stress
  ];

  # ==========================================
  # Power Management
  # ==========================================

  services.tlp = {
    enable = true;
    settings = {
      CPU_SCALING_GOVERNOR_ON_AC = "performance";
      CPU_SCALING_GOVERNOR_ON_BAT = "powersave";
      CPU_ENERGY_PERF_POLICY_ON_AC = "performance";
      CPU_ENERGY_PERF_POLICY_ON_BAT = "power";

      # NVIDIA power management
      RUNTIME_PM_ON_AC = "auto";
      RUNTIME_PM_ON_BAT = "auto";
    };
  };

  services.thermald.enable = true;

  # ==========================================
  # Kernel Settings for Gaming
  # ==========================================

  boot.kernel.sysctl = {
    # Increase file watchers for large games
    "fs.inotify.max_user_watches" = 524288;

    # Network optimizations
    "net.core.netdev_max_backlog" = 16384;

    # VM tweaks
    "vm.swappiness" = 10;
    "vm.vfs_cache_pressure" = 50;
  };
}
