{self, ...}: {
  flake.nixosModules.ow1workstationConfiguration = {
    pkgs,
    lib,
    unstablePkgs,
    ...
  }: {
    # Extend the shared Mango wrapper only for this host.
    programs.mango.package = lib.mkForce (
      self.packages.${pkgs.stdenv.hostPlatform.system}.mangowc.wrap {
        settings.monitor_rule = [
          # Use each monitor's preferred mode (explicit modes also require refresh).
          "name:^DP-1$,scale:1,x:1080,y:0,rr:0,primary:1"
          "name:^HDMI-A-1$,scale:1,x:0,y:0,rr:3"
        ];
      }
    );

    virtualisation.docker = {
      enable = true;
    };
    networking = {
      hostName = "Ow1Workstation";
    };

    environment.systemPackages = [
      pkgs.spotify
    ];

    hardware.graphics.enable = true;
    services.xserver.videoDrivers = ["nvidia"];
    hardware.nvidia.open = true; # see the note above
  };
}
