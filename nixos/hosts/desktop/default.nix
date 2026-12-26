{
  inputs,
  lib,
  pkgs,
  ...
}:
{
  imports = [
    ./hardware-configuration.nix
    ../../modules/system/amd.nix
  ];

  boot.loader.grub.enable = lib.mkForce false;
  boot.loader.timeout = 30;

  boot.loader.limine = {
    enable = true;
    maxGenerations = 3;
    enableEditor = false;
    secureBoot.enable = true;
    enrollConfig = true;
    validateChecksums = true;
    style = {
      backdrop = "000000";
      interface = {
        helpHidden = true;
        branding = "NixOS";
        brandingColor = "5";
      };
      graphicalTerminal = {
        margin = 0;
      };
    };
    extraEntries = ''
      /Windows
          protocol: efi_chainload
          path: boot():/EFI/Microsoft/Boot/bootmgfw.efi
    '';
  };

  system.stateVersion = "26.05";

  environment.systemPackages = [
    inputs.saft.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

  hardware.logitech.wireless.enable = true;
  hardware.wooting.enable = true;
}
