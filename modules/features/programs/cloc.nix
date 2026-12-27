{
  den.aspects.programs.cloc.homeManager = { pkgs, ... }: {
    home.packages = with pkgs; [ cloc ];
  };
}
