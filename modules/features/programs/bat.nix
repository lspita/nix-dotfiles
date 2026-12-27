{
  meta.programs.bat.desktop = null;

  den.aspects.programs.bat.homeManager = { pkgs, ... }: {
    programs.bat = {
      enable = true;
      extraPackages = with pkgs.bat-extras; [ core ];
      config.theme = "ansi"; # follows properly light/dark change by using terminal colors
    };
  };
}
