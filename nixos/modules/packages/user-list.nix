{ lib, pkgs, ... }:
let
  file = "/home/leif/.config/nix-packages.txt";
  names =
    if builtins ? currentSystem && builtins.pathExists file then
      lib.filter (n: n != "" && !lib.hasPrefix "#" n) (
        map lib.strings.trim (lib.splitString "\n" (builtins.readFile file))
      )
    else
      [ ];
in
{
  environment.systemPackages = map (n: lib.getAttrFromPath (lib.splitString "." n) pkgs) names;
}
