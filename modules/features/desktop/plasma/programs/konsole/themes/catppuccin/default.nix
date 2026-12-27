{
  den,
  lib,
  lib2,
  meta,
  ...
}:
let
  mkThemeId = t: "catppuccin-${t}";
  mkThemePath = t: ./${t}.colorscheme;
  themeMeta = t: meta.konsole.themes.${mkThemeId t};
  themeAspect = t: den.aspects.desktop.plasma.programs.konsole.themes.${mkThemeId t};
in
{
  meta.konsole.themes = (
    lib.genAttrs' [ "mocha" "latte" "frappe" "macchiato" ] (
      f: lib.nameValuePair (mkThemeId f) { path = mkThemePath f; }
    )
  );

  den.aspects.desktop.plasma.programs.konsole.themes.catppuccin =
    { host, ... }:
    let
      cfg = lib2.themes.configurations host "catppuccin";
    in
    rec {
      includes = [
        (den.aspects.desktop.plasma.programs.konsole.color-scheme (
          (themeMeta cfg.default.flavor) // { name = "catppuccin"; }
        ))
        (themeAspect cfg.light.flavor)
        (themeAspect cfg.dark.flavor)
        koi
      ];

      koi.includes = [
        (den.aspects.desktop.plasma.programs.konsole.koi {
          dark = mkThemeId cfg.dark.flavor;
          light = mkThemeId cfg.light.flavor;
        })
      ];
    };
}
