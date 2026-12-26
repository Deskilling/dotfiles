{ lib, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    adw-gtk3
    adwaita-icon-theme
    bibata-cursors
    hicolor-icon-theme
    papirus-icon-theme
    fluent-icon-theme
    gnome-themes-extra
    shared-mime-info
    librsvg
    matugen
    darkman
  ];

  programs.dconf.profiles.user.databases = [
    {
      settings."org/gnome/desktop/interface" = {
        icon-theme = "Fluent";
        gtk-theme = "adw-gtk3";
        cursor-theme = "Bibata-Modern-Classic";
        cursor-size = lib.gvariant.mkInt32 24;
      };
    }
  ];

  systemd.packages = [ pkgs.darkman ];
  services.dbus.packages = [ pkgs.darkman ];
  systemd.user.services.darkman.wantedBy = [ "graphical-session.target" ];
}
