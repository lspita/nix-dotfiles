{
  den,
  lib,
  lib2,
  ...
}:
let
  extractThemesFromOptions = lib.filterAttrs (t: _: t != "overrides");
in
{
  den.schema.host = { host, ... }: {
    options = {
      theme = lib.mkOption {
        type =
          with lib.types;
          nullOr (
            enum (den.schema.host.options.themes or { } |> extractThemesFromOptions |> builtins.attrNames)
          );
        default = null;
        description = "Preferred theme";
      };
      themes.overrides =
        let
          # due to infinite recursion to evaulate `themes` here, we cannot create
          # an option per-theme to further strictly type
          mkThemeOverrideOption =
            name:
            lib.mkOption {
              type = lib.types.attrs;
              default = { };
              apply = (
                overrides:
                host.themes
                |> extractThemesFromOptions
                |> lib.mapAttrs (t: original: lib.recursiveUpdate original (overrides.${t} or { }))
              );
              description = "Themes overrides for ${name} variant";
            };
        in
        lib.genAttrs [ "light" "dark" ] mkThemeOverrideOption;
    };
  };

  lib2.themes = {
    selected = host: lib2.optionals.fmapNull (t: host.themes.${t}) host.theme;

    mkThemeAspect =
      host: aspects: lib.optionalAttrs (!isNull host.theme && lib.hasAttr host.theme aspects) aspects.${host.theme};

    configurations = host: theme: {
      default = host.themes.${theme};
      light = host.themes.overrides.light.${theme};
      dark = host.themes.overrides.dark.${theme};
    };
  };
}
