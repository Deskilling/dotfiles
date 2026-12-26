{ pkgs, ... }:
{
  xdg.portal = {
    extraPortals = [
      pkgs.xdg-desktop-portal-gtk
      pkgs.gnome-keyring
    ];
    config.common.default = [ "gtk" ];
    config.common."org.freedesktop.impl.portal.Secret" = [ "gnome-keyring" ];
    config.common."org.freedesktop.impl.portal.Settings" = [
      "darkman"
      "gtk"
    ];
    wlr.settings.screencast = {
      chooser_type = "dmenu";
      chooser_cmd = "${pkgs.rofi}/bin/rofi -dmenu -p Share";
    };
  };
  environment.sessionVariables.GTK_USE_PORTAL = "1";

  services.gvfs.enable = true;
  programs.dconf.enable = true;
}
