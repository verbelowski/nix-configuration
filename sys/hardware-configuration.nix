{ lib, ... }: {
  # Initial ramdisk.
  # Load drivers required to access boot devices.
  boot.initrd.availableKernelModules = [
    "xhci_pci"
    "ahci"
    "nvme"
    "usbhid"
    "usb_storage"
    "sd_mod"
  ];

  # Kernel modules.
  # Enable the Intel virtualization driver.
  boot.kernelModules = [ "kvm-intel" ];

  # Root filesystem.
  # Mount the system partition.
  fileSystems."/" = {
    device = "/dev/disk/by-uuid/XXXXXXXX-XXXX-XXXX-XXXX-XXXXXXXXXXXX";
    fsType = "ext4";
  };

  # EFI System Partition.
  # Restrict the boot partition to root.
  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/XXXX-XXXX";
    fsType = "vfat";
    options = [ "fmask=0077" "dmask=0077" ];
  };

  # Swap space.
  # Activate the designated partition.
  swapDevices = [{
    device = "/dev/disk/by-uuid/XXXXXXXX-XXXX-XXXX-XXXX-XXXXXXXXXXXX";
  }];

  # Host platform.
  # Set the system architecture.
  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
}
