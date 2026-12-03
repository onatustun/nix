{ inputs, ... }: {
  imports = [ (inputs.flake-parts + "/extras/modules.nix") ];

  disabledModules = [
    (inputs.flake-parts + "/modules/apps.nix")
    (inputs.flake-parts + "/modules/nixosModules.nix")
    (inputs.flake-parts + "/modules/overlays.nix")
  ];
}
