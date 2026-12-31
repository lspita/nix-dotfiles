{ lib2, ... }: {
  meta.programs.delta.desktop = null;

  den.aspects.programs.delta.homeManager = { config, pkgs, ... }: {
    programs.delta = {
      enable = true;
      enableGitIntegration = lib2.pkgs.isInstalled config pkgs.git;
    };
  };
}
