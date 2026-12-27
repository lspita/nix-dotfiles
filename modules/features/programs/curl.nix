{
  den.aspects.programs.curl.homeManager = { pkgs, ... }: {
    home.packages = with pkgs; [ curl ];
  };
}
