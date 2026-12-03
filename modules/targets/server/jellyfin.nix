{
  flake.nixosConfigurations.server.module = { config, ... }: {
    services.nginx.virtualHosts."jellyfin.${config.networking.domain}" = {
      enableACME = true;
      forceSSL = true;

      locations."/" = {
        proxyPass = "http://100.107.93.116:8096";
        proxyWebsockets = true;
      };
    };
  };
}
