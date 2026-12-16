{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.custom.rip = {
    enable = lib.mkEnableOption "rip2 with custom configuration";
  };

  config =
    let
      cfg = config.custom.rip;
    in
    lib.mkIf cfg.enable {
      home.packages = [ pkgs.rip2 ];
      home.sessionVariables.GRAVEYARD = "${config.home.homeDirectory}/.graveyard";
    };
}
