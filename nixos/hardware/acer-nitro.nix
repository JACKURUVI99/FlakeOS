# FlakeOS - Acer Nitro ANV15-51 Hardware Configuration
# Specific configuration for Acer Nitro gaming laptops with NVIDIA + Intel hybrid graphics

{ config, lib, pkgs, modulesPath, ... }:

{
  imports = [
    (modulesPath + "/installer/scan/not-detected.nix")
  ];

  # Kernel
  boot.kernelPackages = pkgs.linuxPackages_latest;

  # Kernel modules
  boot.initrd.availableKernelModules = [
    "xhci_pci"
    "thunderbolt"
    "nvme"
    "usb_storage"
    "sd_mod"
    "rtsx_pci_sdmmc"
  ];
  boot.initrd.kernelModules = [ ];
  boot.kernelModules = [ "kvm-intel" ];
  boot.extraModulePackages = [ ];

  # NVIDIA Configuration (Hybrid with Intel)
  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = true;
    powerManagement.finegrained = true;  # For Optimus
    open = true;  # Use open source kernel modules
    nvidiaSettings = true;

    # Optimus PRIME for hybrid graphics
    prime = {
      offload = {
        enable = true;
        enableOffloadCmd = true;  # Provides nvidia-offload command
      };
      intelBusId = "PCI:0:2:0";
      nvidiaBusId = "PCI:1:0:0";
    };

    # Latest driver
    package = config.boot.kernelPackages.nvidiaPackages.latest;
  };

  # Intel graphics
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
    ];
  };

  # Razer mouse support (DeathAdder Essential)
  hardware.openrazer = {
    enable = true;
    users = [ "flakeos" ];  # Add your username
  };

  # Gaming optimizations
  programs.gamemode.enable = true;
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
  };

  # MediaTek MT7921 WiFi (should work out of box)
  # Realtek RTL8111 Ethernet (should work out of box)

  # Power management for gaming laptop
  services = {
    thermald.enable = true;

    # TLP for power management
    tlp = {
      enable = true;
      settings = {
        # Performance on AC
        CPU_SCALING_GOVERNOR_ON_AC = "performance";
        CPU_ENERGY_PERF_POLICY_ON_AC = "performance";

        # Power save on battery
        CPU_SCALING_GOVERNOR_ON_BAT = "powersave";
        CPU_ENERGY_PERF_POLICY_ON_BAT = "power";

        # GPU power management
        RUNTIME_PM_ON_AC = "auto";
        RUNTIME_PM_ON_BAT = "auto";
      };
    };

    # Power profiles daemon (alternative to TLP)
    # power-profiles-daemon.enable = true;
  };

  # Environment for gaming
  environment.systemPackages = with pkgs; [
    # NVIDIA tools
    nvtopPackages.nvidia
    nvidia-system-monitor-qt

    # Razer
    openrazer-daemon
    razergenie
    polychromatic  # Alternative Razer GUI

    # Gaming tools
    mangohud
    gamemode
    lutris
    heroic

    # Vulkan
    vulkan-tools
    vulkan-loader
  ];

  # Razer udev rules
  services.udev.packages = [ pkgs.openrazer-daemon ];

  # For Steam and games
  hardware.steam-hardware.enable = true;

  # Acer Nitro button and fan control
  # The Nitro button typically sends XF86Launch4 or a custom keycode
  # Map it to toggle performance mode

  # Custom keyd config for Nitro button
  services.keyd = {
    enable = true;
    keyboards.default = {
      ids = [ "*" ];
      settings = {
        main = {
          # Map Nitro button (XF86Launch4) to toggle performance mode
          "prog4" = "command(flakeos-toggle-performance)";
        };
      };
    };
  };

  # Acer-specific kernel modules
  boot.extraModulePackages = with config.boot.kernelPackages; [
    # Add acer-wmi-linuwu when available in nixpkgs
  ];

  # Acer fan control via sysfs
  # Create a toggle script for performance mode
  environment.etc."flakeos/toggle-performance.sh" = {
    mode = "0755";
    text = ''
      #!/bin/bash
      # Toggle between balanced and performance modes
      CURRENT=$(cat /sys/class/hwmon/hwmon*/device/platform_profile 2>/dev/null | head -1)

      if [[ "$CURRENT" == "performance" ]]; then
        echo "balanced" | tee /sys/class/hwmon/hwmon*/device/platform_profile 2>/dev/null
        notify-send "🌿 Balanced Mode" "Switched to balanced power profile"
      else
        echo "performance" | tee /sys/class/hwmon/hwmon*/device/platform_profile 2>/dev/null
        notify-send "🔥 Performance Mode" "Switched to performance profile"
      fi
    '';
  };
}
