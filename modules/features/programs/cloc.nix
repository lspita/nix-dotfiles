{
  meta.programs.cloc.desktop = null;

  den.aspects.programs.cloc.homeManager = { pkgs, ... }: {
    home.packages = with pkgs; [ cloc ];
  };
}
