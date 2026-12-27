{
  meta.programs.nano = { };

  den.aspects.programs.nano.homeManager = { pkgs, ... }: {
    home.packages = with pkgs; [ nano ];
    xdg.configFile."nano/nanorc".source = ./nanorc;
  };
}
