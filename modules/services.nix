{ ... }:

{
  virtualisation.docker = {
    enable = true;
    autoPrune = {
      enable = true;
      dates = "weekly";
    };
  };

  # Declarative container pattern (inject secrets via environmentFiles outside Git)
  virtualisation.oci-containers = {
    backend = "docker";
    containers = {
      # Example reverse-proxy / service definition:
      # caddy = {
      #   image = "caddy:2-alpine";
      #   ports = [ "80:80" "443:443" ];
      #   volumes = [ "/srv/caddy/Caddyfile:/etc/caddy/Caddyfile:ro" ];
      # };
    };
  };
}
