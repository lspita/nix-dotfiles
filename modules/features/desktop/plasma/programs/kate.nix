{ den, ... }: {
  meta.programs = {
    kwrite = {
      exec = "kwrite";
      desktop = "org.kde.kwrite.desktop";
      aspect = den.aspects.desktop.plasma.programs.kate;
    };
    kate = {
      exec = "kate";
      desktop = "org.kde.kate.desktop";
      aspect = den.aspects.desktop.plasma.programs.kate;
    };
  };

  den.aspects.desktop.plasma.programs.kate.homeManager = { pkgs, ... }: {
    home.packages = with pkgs.kdePackages; [ kate ]; # provides both kate and kwrite

    programs.plasma.configFile.kwriterc = {
      "KTextEditor View"."Scroll Past End" = true;
    };
  };
}
