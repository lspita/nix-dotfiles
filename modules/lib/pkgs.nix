{ lib, ... }: {
  lib2.pkgs = {
    isInstalled =
      config: nameOrPkg:
      let
        name = if builtins.isString nameOrPkg then nameOrPkg else lib.getName nameOrPkg;
        pkgsLists = if config ? home then config.home.packages else config.environment.systemPackages;
      in
      config.programs.${name}.enable or false
      || lib.any (p: (lib.getName p) == name) (lib.lists.flatten pkgsLists);

    listGroup = pkgsGroup: builtins.filter (pkg: lib.isDerivation pkg) (builtins.attrValues pkgsGroup);
  };
}
