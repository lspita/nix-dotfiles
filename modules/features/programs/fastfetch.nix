{
  meta.programs.fastfetch.desktop = null;

  den.aspects.programs.fastfetch = rec {
    includes = [ nf-alias ];

    homeManager.programs.fastfetch = {
      enable = true;
    };

    nf-alias.homeManager.home.shellAliases.neofetch = "fastfetch";
  };
}
