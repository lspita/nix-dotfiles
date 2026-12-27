{ lib, lib2, ... }: {
  den.aspects.desktop.plasma.appearance.themes.catppuccin =
    { host, pkgs, ... }:
    let
      inherit (lib) unique toCamelCase;
      inherit (lib2.strings) toPascalCase;
      cfg = lib2.themes.configurations host "catppuccin";
      setColors = config: !(lib2.pkgs.isInstalled config pkgs.kdePackages.koi);
    in
    rec {
      includes = [ cursors ];

      homeManager =
        { config, pkgs, ... }:
        {
          home.packages = with pkgs; [
            (catppuccin-kde.override {
              flavour = unique [
                cfg.default.flavor
                cfg.dark.flavor
                cfg.light.flavor
              ];
              accents = unique [
                cfg.default.accent
                cfg.dark.accent
                cfg.light.accent
              ];
              winDecStyles = [ "classic" ];
            })
          ];
          programs.plasma.workspace = {
            theme = "default"; # use breeze and override colors
          }
          // (lib.attrsets.optionalAttrs (setColors config) {
            colorScheme = "Catppuccin${toPascalCase "${cfg.default.flavor} ${cfg.default.accent}"}";
          });
        };

      cursors.homeManager =
        { config, pkgs, ... }:
        {
          home.packages =
            [
              (cfg.dark // { accent = "light"; })
              cfg.dark
              (cfg.light // { accent = "dark"; })
              cfg.light
            ]
            |> map (
              { flavor, accent, ... }:
              pkgs.catppuccin-cursors.${toCamelCase "${flavor} ${accent}"}
            );
          programs.plasma.workspace = lib.attrsets.optionalAttrs (setColors config) {
            cursor.theme = "catppuccin-${cfg.default.flavor}-${cfg.default.accent}-cursors";
          };
        };
    };
}
