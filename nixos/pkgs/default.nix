final: prev:
let
  nvsources = final.callPackage ./_sources/generated.nix { };
  callPackage = prev.lib.callPackageWith (final // { inherit nvsources; });
  folders = removeAttrs (builtins.readDir ./.) [
    "_sources"
    "default.nix"
    "nvfetcher.toml"
  ];
in
builtins.mapAttrs (name: _: callPackage ./${name}/package.nix { }) folders
