{
  den,
  lib,
  lib2,
  meta,
  ...
}:
let
  themesRoot = ./.;
  colorSchemeFileExt = ".colorscheme";
  colorSchemeType = lib.types.submodule (
    { config, ... }: {
      options = {
        path = lib.mkOption {
          type = lib.types.path;
          description = "Color scheme file path";
        };
        name = lib.mkOption {
          type = lib.types.str;
          default = lib2.programs.konsole.color-scheme.mkName config.path;
          description = "Color scheme name";
        };
      };
    }
  );
in
{
  options.meta.konsole.themes = lib.mkOption {
    type = lib.types.attrsOf colorSchemeType;
    default = { };
    description = "Collection of konsole themes";
  };

  config = {
    lib2.programs.konsole = {
      color-scheme.mkName =
        p:
        p # /nix/store/.../themes/foo/bar.colorscheme
        |> lib.path.removePrefix themesRoot # ./foo/bar.colorscheme
        |> lib.removePrefix "./" # foo/bar.colorscheme
        |> lib.removeSuffix colorSchemeFileExt # foo/bar
        |> lib.replaceString "/" "-"; # foo-bar;
    };

    den.aspects.desktop.plasma.programs.konsole = rec {
      includes = [ theme ];

      color-scheme = c: {
        homeManager =
          { config, host, ... }:
          {
            programs.konsole = {
              customColorSchemes.${c.name} = c.path;
              profiles.${c.name} =
                let
                  plasmaMonospaceFont = config.programs.plasma.fonts.fixedWidth or null;
                  monospaceFont =
                    (
                      if isNull plasmaMonospaceFont then
                        lib2.optionals.getOrDefault {
                          name = "monospace";
                          size = 1;
                        } host.fonts.monospace
                      else
                        (
                          plasmaMonospaceFont
                          // {
                            name = plasmaMonospaceFont.family;
                            size = plasmaMonospaceFont.pointSize;
                          }
                        )
                    )
                    |> lib2.fonts.withZoom 1.2
                    |> lib2.fonts.withRoundedSize;
                in
                {
                  colorScheme = c.name;
                  font = monospaceFont;
                };
            };
          };
      };

      themes = meta.konsole.themes |> lib.mapAttrs (_: color-scheme);

      koi =
        variants:
        let
          cfg = lib.getAttrs [ "light" "dark" ] (v: meta.konsole.themes.${variants.${v}}.name);
        in
        {
          homeManager =
            { host, ... }:
            lib.optionalAttrs
              (
                builtins.isAttrs variants
                && variants ? dark
                && variants ? light
                && host.hasAspect den.aspects.desktop.plasma.programs.koi
              )
              {
                features.desktop.plasma.programs.koi.konsole = {
                  enable = true;
                  variants = {
                    dark = cfg.dark.name;
                    light = cfg.light.name;
                  };
                };
              };
        };

      theme =
        { host, ... }:
        lib.optionalAttrs (!isNull host.theme) (
          let
            themeAspects = den.aspects.desktop.plasma.programs.konsole.themes;
          in
          {
            includes = [ (themeAspects.${host.theme} or { }) ];

            homeManager = { config, pkgs, ... }: {
              programs.konsole.defaultProfile =
                if (!lib2.pkgs.isInstalled config pkgs.kdePackages.koi) && (builtins.hasAttr host.theme themeAspects) then
                  host.theme
                else
                  null;
            };
          }
        );
    };
  };
}
