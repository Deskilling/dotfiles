{ inputs, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    btop
    chezmoi
    fastfetch
    git
    keychain
    lazygit
    micro
    inputs.cde.packages.${pkgs.stdenv.hostPlatform.system}.default

    # Shell
    starship
    zoxide
  ];

  environment.variables.EDITOR = "micro";

  programs.direnv.enable = true;
}
