{ lib, ... }: {
  # ...
  # ...
  boot.initrd.availableKernelModules = [
    "xhci_pci"
    "ahci"
    "nvme"
    "usbhid"
    "uas"
    "usb_storage"
    "sd_mod"
  ];

  # ...
  # ...
  boot.kernelModules = [ "kvm-intel" ];

  # ...
  # ...
  fileSystems."/" = {
    device = "/dev/disk/by-uuid/8d9992eb-981b-4caf-b5bf-454a54330bac";
    fsType = "ext4";
  };

  # ...
  # ...
  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/97E5-505C";
    fsType = "vfat";
    options = [ "fmask=0077" "dmask=0077" ];
  };

  # ...
  # ...
  swapDevices = [
    {
      device = "/dev/disk/by-uuid/f201a623-51ac-4057-9008-ca03c660836c";
    }
  ];

  # ...
  # ...
  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
}
