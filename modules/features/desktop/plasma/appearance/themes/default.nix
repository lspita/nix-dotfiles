{ den, lib2, ... }: {
  den.aspects.desktop.plasma.appearance = {
    theme = { host, ... }: {
      includes = [ (lib2.themes.mkThemeAspect host den.aspects.desktop.plasma.appearance.themes) ];
    };
  };
}
