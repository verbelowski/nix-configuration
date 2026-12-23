{ lib, ... }: {
  # Initial ramdisk.
  # Load drivers required to access boot devices.
  boot.initrd.availableKernelModules = [
    "xhci_pci"
    "ahci"
    "nvme"
    "usbhid"
    "uas"
    "usb_storage"
    "sd_mod"
  ];

  # Kernel modules.
  # Enable the Intel virtualization driver.
  boot.kernelModules = [ "kvm-intel" ];

  # Root filesystem.
  # Mount the system partition.
  fileSystems."/" = {
    device = "/dev/disk/by-uuid/8d9992eb-981b-4caf-b5bf-454a54330bac";
    fsType = "ext4";
  };

  # EFI System Partition.
  # Limit access to boot files to root.
  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/97E5-505C";
    fsType = "vfat";
    options = [ "fmask=0077" "dmask=0077" ];
  };

  # Paging area.
  # Extend memory with a dedicated disk partition.
  swapDevices = [
    {
      device = "/dev/disk/by-uuid/f201a623-51ac-4057-9008-ca03c660836c";
    }
  ];

  # Host platform.
  # Set the system architecture.
  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
}
