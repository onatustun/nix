{ inputs, ... }:
let
  inherit (inputs.deploy-rs.lib.x86_64-linux) activate;
in
{
  flake = { config, ... }: {
    deploy.nodes.server = {
      hostname = "159.195.36.147";

      profiles.system = {
        sshUser = "root";
        path = activate.nixos config.nixosConfigurations.server;
      };
    };
  };
}
