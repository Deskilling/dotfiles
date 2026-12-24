{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    cider-2
    loupe
    ffmpeg # needed by mpv-gallery-view thumbnail generation

    (mpv.override {
      youtubeSupport = false;
      scripts = with mpvScripts; [
        modernz
        thumbfast
        mpv-gallery-view
        mpris
        autoload
        memo
        mpv-cheatsheet-ng
      ];
    })
  ];

  environment.etc."mpv/shaders".source = pkgs.anime4k;

  programs.obs-studio.enable = true;
}
