{ den, lib, ... }: {
  den.aspects.desktop.plasma = {
    plugins = {
      includes = with den.aspects.desktop.plasma.plugins; [
        # dynamic-workspaces
      ];
    };

    plugin =
      {
        pkg,
        additionalPkgs ? (_: [ ]),
        name ? null,
        settings ? { },
        enable ? true,
      }:
      {
        homeManager =
          { pkgs, ... }:
          let
            mainPkg = (pkg pkgs);
            pluginName = if isNull name || builtins.stringLength name == 0 then lib.getName mainPkg else name;
            pkgsList = lib.unique ([ mainPkg ] ++ (additionalPkgs pkgs));
          in
          {
            home.packages = pkgsList;
            programs.plasma.configFile.kwinrc = {
              Plugins."${pluginName}Enabled" = enable;
              "Script-${pluginName}" = settings;
            };
          };
      };
  };
}
