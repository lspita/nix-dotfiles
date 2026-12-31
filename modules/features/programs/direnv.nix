{
  meta.programs.direnv.desktop = null;

  den.aspects.programs.direnv.homeManager.programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };
}
