{
  self,
  moduleWithSystem,
  ...
}: {
  flake.nixosModules.gaming = moduleWithSystem ({
    pkgs,
    unstablePkgs,
    ...
  }: let
    modules = with self.nixosModules; [
      steam
    ];
  in {
    imports = modules;
  });
}
