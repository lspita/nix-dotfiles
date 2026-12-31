{ inputs, ... }: {
  # https://nix-community.github.io/home-manager/nix-flakes/flake-parts.html#flake-parts-module
  imports = [ inputs.home-manager.flakeModules.home-manager ];

  den.aspects.home-manager = {
    os.home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
    };

    homeManager = { lib, ... }: {
      _module.args.lib-hm = lib.hm;
    };
  };
}
