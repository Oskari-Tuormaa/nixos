{ pkgs, ... }:
{
  systemd.user.services.dropbox = {
    enable = true;
    description = "Dropbox service";
    wantedBy = [ "default.target" ];
    serviceConfig = {
      Type = "simple";
      ExecStart = "${pkgs.dropbox}/bin/dropbox";
      Restart = "on-failure";
    };
  };
}
