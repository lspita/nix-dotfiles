{ den, ... }: {
  den.aspects.desktop.plasma.plugins.dynamic-workspaces = den.aspects.desktop.plasma.plugin {
    pkg = (pkgs: pkgs.kdePackages.dynamic-workspaces);
    name = "dynamic_workspaces";
    settings = {
      keepEmptyMiddleDesktops = false;
    };
  };
}
