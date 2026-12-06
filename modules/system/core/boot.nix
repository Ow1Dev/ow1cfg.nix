{...}: {
  flake.nixosModules.bootloader = {pkgs, ...}: {
    boot = {
      loader = {
        systemd-boot.enable = false;

        efi = {
          canTouchEfiVariables = true;
          efiSysMountPoint = "/boot";
        };

        grub = {
          enable = true;
          efiSupport = true;
          device = "nodev";
          useOSProber = true;
        };
      };

      kernelPackages = pkgs.linuxPackages_latest;
    };
  };
}
