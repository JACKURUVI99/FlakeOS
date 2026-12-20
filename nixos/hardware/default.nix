# FlakeOS - Default Hardware Configuration
# Generic hardware configuration for x86_64 systems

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
    "ahci"
    "nvme"
    "usb_storage"
    "sd_mod"
    "rtsx_pci_sdmmc"
  ];
  boot.initrd.kernelModules = [ ];
  boot.kernelModules = [ "kvm-intel" "kvm-amd" ];
  boot.extraModulePackages = [ ];

  # Filesystem support
  boot.supportedFilesystems = [ "ntfs" "btrfs" "ext4" "xfs" "fat" "vfat" ];

  # Hardware
  hardware = {
    # CPU microcode
    cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
    cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;

    # Firmware
    enableRedistributableFirmware = true;
    enableAllFirmware = true;

    # OpenGL
    opengl = {
      enable = true;
      driSupport = true;
      driSupport32Bit = true;
      extraPackages = with pkgs; [
        intel-media-driver
        vaapiIntel
        vaapiVdpau
        libvdpau-va-gl
        mesa
      ];
    };

    # Bluetooth
    bluetooth = {
      enable = true;
      powerOnBoot = true;
      settings = {
        General = {
          Enable = "Source,Sink,Media,Socket";
        };
      };
    };
  };

  # Power management
  powerManagement = {
    enable = true;
    cpuFreqGovernor = "powersave";
  };

  services = {
    # Firmware updates
    fwupd.enable = true;

    # Thermald for Intel
    thermald.enable = true;

    # TLP for power management
    tlp = {
      enable = true;
      settings = {
        CPU_SCALING_GOVERNOR_ON_AC = "performance";
        CPU_SCALING_GOVERNOR_ON_BAT = "powersave";
        CPU_ENERGY_PERF_POLICY_ON_AC = "performance";
        CPU_ENERGY_PERF_POLICY_ON_BAT = "power";
      };
    };

    # UPower for battery info
    upower.enable = true;
  };

  # Swapfile (can be customized during install)
  swapDevices = [ ];

  # Network config (populated during install)
  networking.useDHCP = lib.mkDefault true;
}
