{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    zed-editor

    nil
    nixd
    nixfmt

    nix-init
    nix-tree
    nvfetcher
    jq
  ];
}
