{ lib, ... }: {
  # Early drivers.
  # Anything needed for mounting root loads first.
  boot.initrd.availableKernelModules = [
    "xhci_pci"
    "ahci"
    "nvme"
    "usbhid"
    "uas"
    "usb_storage"
    "sd_mod"
  ];

  # Virtualisation support.
  # Enables virtual machines on this Intel chip.
  boot.kernelModules = [ "kvm-intel" ];

  # Root volume.
  # Finds it by UUID, since device letters change.
  fileSystems."/" = {
    device = "/dev/disk/by-uuid/8d9992eb-981b-4caf-b5bf-454a54330bac";
    fsType = "ext4";
  };

  # EFI partition.
  # Loader data stays hidden from other accounts.
  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/97E5-505C";
    fsType = "vfat";
    options = [ "fmask=0077" "dmask=0077" ];
  };

  # Overflow area.
  # Gives memory extra room under heavy load.
  swapDevices = [
    {
      device = "/dev/disk/by-uuid/f201a623-51ac-4057-9008-ca03c660836c";
    }
  ];

  # Target architecture.
  # Low priority, so another module could override it.
  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
}
