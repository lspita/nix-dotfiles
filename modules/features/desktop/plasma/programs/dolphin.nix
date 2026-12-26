{ den, ... }: {
  meta.programs.dolphin = {
    exec = "dolphin";
    desktop = "org.kde.dolphin.desktop";
    aspect = den.aspects.desktop.plasma.programs.dolphin;
  };

  den.aspects.desktop.plasma.programs.dolphin.homeManager = { pkgs, ... }: {
    home.packages = with pkgs.kdePackages; [ dolphin ];
  };
}
