{
  meta.programs.curl.desktop = null;

  den.aspects.programs.curl.homeManager = { pkgs, ... }: {
    home.packages = with pkgs; [ curl ];
  };
}
