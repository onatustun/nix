{ inputs, ... }: {
  imports = [ (inputs.process-compose-flake.sourceInfo.outPath + "/nix/flake-module.nix") ];

  perSystem =
    { pkgs, lib, ... }:
    let
      dbName = "bambuddy";
      inherit (pkgs.writers) writeNuBin;
      inherit (lib.meta) getExe;
    in
    {
      process-compose.bambuddy-dev = { config, ... }: {
        imports = [ (inputs.services-flake.sourceInfo.outPath + "/nix/process-compose/default.nix") ];

        services.postgres.pg = {
          enable = true;
          initialDatabases = [ { name = dbName; } ];
        };

        settings.processes.bambuddy = {
          command = writeNuBin "bambuddy-dev.nu" /* nu */ ''
            let data_dir = ($env.PWD)/data/bambuddy
            let log_dir = ($data_dir)/log

            mkdir $log_dir

            with-env {
              DATA_DIR: $data_dir
              LOG_DIR: $log_dir
              DATABASE_URL: ("${
                config.services.postgres.pg.connectionURI { inherit dbName; }
              }" | str replace postgres postgresql+asyncpg)
            } {
              ^${
                getExe
                <| pkgs.bambuddy.overrideAttrs (
                  { src, ... }: {
                    version = "1.3.2";
                    src = src.override { hash = "sha256-e+/9EWQ1Peba2a7epk99rAKeN7u9jDrr2ArVvZ/aHek="; };
                  }
                )
              }
            }
          '';

          depends_on.pg.condition = "process_healthy";

          readiness_probe.http_get = {
            host = "127.0.0.1";
            port = 8000;
          };
        };
      };
    };
}
