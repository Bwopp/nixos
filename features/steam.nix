{ config, pkgs, lib, ... }:
{
  options.features.steam.enable = lib.mkEnableOption "steam";

  config = lib.mkIf config.features.steam.enable {
    programs.steam = {
      enable = true;
      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = true;
      localNetworkGameTransfers.openFirewall = true;
      gamescopeSession.enable = true;
      protontricks.enable = true;
      package = pkgs.steam.override {
        extraArgs = "-system-composer";
      };
      extraCompatPackages = with pkgs; [
        proton-ge-bin
        proton-cachyos-bin
      ];
    };

    programs.gamemode.enable = true;
  };
}