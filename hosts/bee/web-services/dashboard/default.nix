{ config, lib, ... }@args:
let
  staticSite = import ../static-site.nix args;
  root = "/srv/beefarm/dashboard";
in
{
  imports = [
    (staticSite "dashboard" {
      inherit root;
      extraConfig = ''
        autoindex on;
        disable_symlinks on;
      '';
      locations."= /".extraConfig = ''
        index /_dashboard-landing.html;
      '';
      locations."= /_dashboard-landing.html".extraConfig = ''
        internal;
        alias ${./landing.html};
      '';
      locations."= /_reports/".extraConfig = ''
        alias ${root}/;
        # Skip the usual index.html lookup so every report appears in the listing.
        index .dashboard-directory-listing;
        autoindex_format json;
      '';
    })
  ];

  services.beefarm.sites.dashboard = {
    subdomain = "html";
    port = 8002;
    anubis.enable = true;
  };

  systemd.tmpfiles.rules = [
    "d /srv/beefarm 0750 justin nginx -"
    "d ${root} 0750 justin nginx -"
  ];
}
