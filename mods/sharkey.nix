{
  modulesPath,
  config,
  pkgs,
  nixpkgs,
  lib,
  ...
}:

let
  originalRenameModule = builtins.readFile (modulesPath + "/rename.nix");

  patchedRenameModule = builtins.toFile "rename.nix" (
    builtins.replaceStrings
      [
        "(mkRemovedOptionModule [ \"services\" \"sharkey\" ] ''\n      services.sharkey has been removed together with pkgs.sharkey.\n    '')"
      ]
      [ "" ]
      originalRenameModule
  );
in
{
  disabledModules = [ "rename.nix" ];
  imports = [
    patchedRenameModule
    ../pkgs/sharkey/module.nix
  ];
  nixpkgs.overlays = [
    (final: prev: {
      sharkey = final.callPackage ../pkgs/sharkey/package.nix { };
    })
  ];

  nixpkgs.config.permittedInsecurePackages = [
    "pnpm-10.34.0"
  ];

  services.sharkey = {
    enable = true;
    settings = {
      url = "https://froggo.garden/";
      id = "aid";
      mediaDirectory = "/mnt/data/sharkey/media";
    };
  };

  environment.systemPackages = [ pkgs.ffmpeg ];

  users.groups.sharkey = {
  };

  users.users.sharkey = {
    isSystemUser = true;
    group = "sharkey";
  };

  systemd.services.sharkey.serviceConfig.User = "sharkey";

  systemd.services.sharkey.serviceConfig.Group = "sharkey";

  systemd.tmpfiles.settings = {
    "10-sharkey-media" = {
      "/mnt/data/sharkey/media" = {
        d = {
          user = "sharkey";
          group = "sharkey";
          mode = "770";
        };
      };
    };
  };

  services.nginx.virtualHosts."froggo.garden" = {
    locations."/" = {
      proxyPass = "http://localhost:${toString config.services.sharkey.settings.port}";
    };
    useACMEHost = "froggo-garden";
    forceSSL = true;
  };
}
