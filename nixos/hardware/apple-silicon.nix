# FlakeOS - Apple Silicon Hardware Configuration
# Configuration for M1/M2/M3 Macs (aarch64-apple)

{ config, lib, pkgs, modulesPath, ... }:

{
  imports = [
    (modulesPath + "/installer/scan/not-detected.nix")
  ];

  # Apple Silicon specific kernel
  boot.kernelPackages = pkgs.linuxPackages_latest;

  # Kernel modules for Apple Silicon
  boot.initrd.availableKernelModules = [
    "xhci_pci"
    "usbhid"
    "usb_storage"
    "nvme"
  ];
  boot.kernelModules = [ ];
  boot.extraModulePackages = [ ];

  # Apple Silicon firmware
  hardware.asahi = {
    peripheralFirmwareDirectory = ./firmware;
    useExperimentalGPUDriver = true;
    experimentalGPUInstallMode = "replace";
  };

  # Hardware settings
  hardware = {
    enableRedistributableFirmware = true;

    # OpenGL with Asahi
    opengl = {
      enable = true;
      driSupport = true;
      package = pkgs.mesa-asahi-edge.drivers;
    };

    # Bluetooth
    bluetooth = {
      enable = true;
      powerOnBoot = true;
    };
  };

  # Power management
  powerManagement.enable = true;

  # Services
  services = {
    # Power management for Apple Silicon
    tlp.enable = false;  # Use Apple's own power management
  };

  # Filesystem
  fileSystems = {
    "/" = {
      device = "/dev/disk/by-label/nixos";
      fsType = "ext4";
    };
    "/boot" = {
      device = "/dev/disk/by-label/boot";
      fsType = "vfat";
    };
  };

  # Note: Apple Silicon uses different boot process
  # This is a placeholder - actual config depends on Asahi Linux setup
}
