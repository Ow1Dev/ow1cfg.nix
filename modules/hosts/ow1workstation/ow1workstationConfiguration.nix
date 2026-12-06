{...}: {
  flake.nixosModules.ow1workstationConfiguration = {
    pkgs,
    unstablePkgs,
    ...
  }: {
    virtualisation.docker = {
      enable = true;
    };
    networking = {
      hostName = "Ow1Workstation";
    };

    environment.systemPackages = [
      pkgs.spotify
    ];
  };
}
