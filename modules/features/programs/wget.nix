{
  meta.programs.wget.desktop = null;

  den.aspects.programs.wget.homeManager = { pkgs, ... }: {
    home.packages = with pkgs; [ wget ];
  };
}
