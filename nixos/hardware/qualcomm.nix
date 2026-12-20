# FlakeOS - Qualcomm Snapdragon Hardware Configuration
# Configuration for Snapdragon laptops (aarch64-qualcomm)

{ config, lib, pkgs, modulesPath, ... }:

{
  imports = [
    (modulesPath + "/installer/scan/not-detected.nix")
  ];

  # Kernel for Snapdragon
  boot.kernelPackages = pkgs.linuxPackages_latest;

  # Kernel modules for Snapdragon
  boot.initrd.availableKernelModules = [
    "xhci_pci"
    "nvme"
    "usb_storage"
    "sd_mod"
    "ufs_qcom"
  ];
  boot.kernelModules = [ ];
  boot.extraModulePackages = [ ];

  # Snapdragon firmware
  hardware = {
    enableRedistributableFirmware = true;
    enableAllFirmware = true;

    # OpenGL
    opengl = {
      enable = true;
      driSupport = true;
      extraPackages = with pkgs; [
        mesa
      ];
    };

    # Bluetooth
    bluetooth = {
      enable = true;
      powerOnBoot = true;
    };
  };

  # Power management - critical for Snapdragon battery life
  powerManagement = {
    enable = true;
    cpuFreqGovernor = "schedutil";
  };

  services = {
    # Power management
    tlp = {
      enable = true;
      settings = {
        CPU_SCALING_GOVERNOR_ON_AC = "schedutil";
        CPU_SCALING_GOVERNOR_ON_BAT = "schedutil";
        PLATFORM_PROFILE_ON_AC = "balanced";
        PLATFORM_PROFILE_ON_BAT = "low-power";
      };
    };

    # UPower
    upower.enable = true;
  };

  # Networking - Qualcomm specific
  networking.useDHCP = lib.mkDefault true;
}
