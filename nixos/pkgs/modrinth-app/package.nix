{
  lib,
  stdenv,
  nvsources,
  dpkg,
  writeShellScriptBin,
  buildFHSEnv,
  autoPatchelfHook,
  wrapGAppsHook3,
  addDriverRunpath,
  alsa-lib,
  bubblewrap,
  flite,
  glib-networking,
  gsettings-desktop-schemas,
  jdk8,
  jdk17,
  jdk21,
  jdk25,
  libGL,
  libjack2,
  libpulseaudio,
  libseccomp,
  libsoup_3,
  libx11,
  libxcursor,
  libxext,
  libxkbcommon,
  libxrandr,
  libxxf86vm,
  pipewire,
  udev,
  vulkan-loader,
  wayland,
  webkitgtk_4_1,
  xdg-dbus-proxy,
  xrandr,
}:

let
  gameLibPkgs = [
    libGL
    libx11
    libxcursor
    libxext
    libxrandr
    libxxf86vm
    libxkbcommon
    wayland
    (lib.getLib stdenv.cc.cc)
    vulkan-loader
    flite
    alsa-lib
    libjack2
    libpulseaudio
    pipewire
    udev
  ];

  gameLibs = lib.makeLibraryPath ([ addDriverRunpath.driverLink ] ++ gameLibPkgs);

  javaWithGameLibs =
    jdk:
    writeShellScriptBin "java" ''
      export LD_LIBRARY_PATH=${gameLibs}
      exec ${jdk}/bin/java "$@"
    '';

  javas = map javaWithGameLibs [
    jdk25
    jdk21
    jdk17
    jdk8
  ];

  tools = [
    bubblewrap
    xdg-dbus-proxy
    xrandr
  ];

  wrapFHS =
    base:
    buildFHSEnv {
      inherit (base) pname version meta;
      targetPkgs = _: [ base ] ++ gameLibPkgs;
      executableName = "ModrinthApp";
      runScript = "ModrinthApp";
      extraInstallCommands = "ln -s ${base}/share $out/share";
    };
in
wrapFHS (
  stdenv.mkDerivation {
    inherit (nvsources.modrinth-app) pname version src;

    nativeBuildInputs = [
      dpkg
      autoPatchelfHook
      wrapGAppsHook3
    ];

    buildInputs = [
      glib-networking
      gsettings-desktop-schemas
      libseccomp
      libsoup_3
      webkitgtk_4_1
    ];

    installPhase = ''
      runHook preInstall
      mkdir -p $out
      cp -r usr/bin usr/share $out/
      runHook postInstall
    '';

    preFixup = ''
      gappsWrapperArgs+=(
        --prefix PATH : ${lib.makeSearchPath "bin" javas}
        --prefix PATH : ${lib.makeBinPath tools}
        --prefix LD_LIBRARY_PATH : ${gameLibs}
      )
    '';

    meta = {
      mainProgram = "ModrinthApp";
      license = lib.licenses.unfreeRedistributable;
    };
  }
)
