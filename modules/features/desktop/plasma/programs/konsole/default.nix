{ den, ... }: {
  meta.programs.konsole = {
    exec = "konsole";
    desktop = "org.kde.konsole.desktop";
    aspect = den.aspects.desktop.plasma.programs.konsole;
  };

  den.aspects.desktop.plasma.programs.konsole.homeManager = { pkgs, ... }: {
    home.packages = with pkgs.kdePackages; [ konsole ];

    programs.konsole = {
      enable = true;
      extraConfig = {
        Scrolling = {
          ScrollBarPosition = 2;
          HighlightScrolledLines = false;
        };
        "Terminal Features".BlinkingCursorEnabled = true;
      };
    };
  };
}
