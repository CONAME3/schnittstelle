{ config, lib, pkgs, ... }:
let
  cfg = config.programs.schnittstelle;

in {
  options.programs.schnittstelle = {
    enable = lib.mkEnableOption "schnittstelle";
    package = lib.mkOption {
      type = lib.types.package;
    };
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ cfg.package ];
  };
}
