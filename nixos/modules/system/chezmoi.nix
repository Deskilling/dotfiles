{ pkgs, ... }:
{
  systemd.services.chezmoi-apply = {
    description = "Apply dotfiles from this system generation";
    wantedBy = [ "multi-user.target" ];
    unitConfig.RequiresMountsFor = "/home/leif";
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
      User = "leif";
    };
    script = "${pkgs.chezmoi}/bin/chezmoi apply --no-tty --force --source ${../../../chezmoi}";
  };
}
