{ inputs, pkgs, ... }:
{
  nix.package = inputs.lix.packages.${pkgs.stdenv.hostPlatform.system}.default;

  nixpkgs.config.allowUnfree = true;

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  hardware = {
    enableAllFirmware = true;
    enableRedistributableFirmware = true;
  };

  hardware.firmware = [ pkgs.linux-firmware ];
}