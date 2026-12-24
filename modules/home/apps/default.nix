{ lib, hostInfo, ... }@inputs:
with lib.custom;
modules.mkDefaultsModule inputs ./. {
  config =
    { setDefaultSubconfig, ... }:
    let
      notWsl = !hostInfo.wsl;
    in
    setDefaultSubconfig {
      vscode.enable = notWsl;
      zed = {
        enable = true;
        package.enable = notWsl;
      };
      obsidian.enable = notWsl;
      # libreoffice.enable = notWsl;
      # onlyoffice.enable = notWsl;
      bitwarden = {
        enable = notWsl;
        # autostart.enable = true;
        sshAgent.enable = true;
      };
      firefox = {
        enable = notWsl;
        passwordManager.enable = false; # use bitwarden instead
      };
      spotify.enable = notWsl;
      # discord.enable = notWsl;
      # android-studio.enable = notWsl;
      # hoppscotch.enable = notWsl;
      vlc.enable = notWsl;
      # kdenlive.enable = notWsl;
      element.enable = notWsl;
      slack.enable = notWsl;
      # nicotine-plus.enable = notWsl;
      stremio.enable = notWsl;
    };
}
