{ inputs, ... }: {
  imports = [ (inputs.treefmt-nix + "/flake-module.nix") ];

  perSystem = { config, ... }: {
    make-shells.default.inputsFrom = [ config.treefmt.build.devShell ];
    pre-commit.settings.hooks.treefmt.enable = true;

    treefmt = {
      settings.excludes = [ ".tack/**" ];

      programs = {
        deadnix.enable = true;
        nixf-diagnose.enable = true;
        nixfmt.enable = true;
        statix.enable = true;
      };
    };
  };
}
