{
  self,
  inputs,
  ...
}: {
  flake.nixosConfigurations.Ow1Workstation = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      desktop
      ow1workstationConfiguration
      development
      localsend
      gaming
    ];
  };
}
