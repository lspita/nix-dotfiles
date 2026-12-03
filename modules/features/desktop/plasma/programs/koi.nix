{ lib, lib2, ... }: {
  den.aspects.desktop.plasma.programs.koi.homeManager = { config, pkgs, ... }: {
    options =
      let
        mkThemeOption =
          description:
          lib.mkOption {
            inherit description;
            type = lib.types.nullOr lib.types.str;
            default = null;
          };
        mkLightDarkThemeOption = description: {
          enable = lib.mkEnableOption description;
          light = mkThemeOption "${description} (light)";
          dark = mkThemeOption "${description} (dark)";
        };
      in
      {
        features.desktop.plasma.programs.koi = {
          themes = {
            colors = mkLightDarkThemeOption "colors"; # plasma-apply-colorscheme --list-schemes
            cursor = mkLightDarkThemeOption "cursor theme"; # plasma-apply-cursortheme --list-themes
            gtk = mkLightDarkThemeOption "gtk theme"; # ls /var/run/current-system/sw/share/themes
            konsole = mkLightDarkThemeOption "konsole profile"; # ls ~/.local/share/konsole
          };
          shortcuts.toggle = lib2.plasma.shortcuts.mkOption { } "toggle light/dark mode";
        };
      };
    config =
      # https://github.com/baduhai/Koi
      let
        cfg = config.features.desktop.plasma.programs.koi;
        koiPackage = pkgs.kdePackages.koi;
        koiScriptsDataDir = "koi/scripts";
        koiScriptDark = "${koiScriptsDataDir}/dark.sh";
        koiScriptLight = "${koiScriptsDataDir}/light.sh";
      in
      {
        home.packages = [ koiPackage ];
        xdg = {
          autostart.entries = [ "${koiPackage}/share/applications/local.KoiDbusInterface.desktop" ];
          dataFile =
            let
              mkScript =
                enable:
                { dark, light }:
                if enable then
                  { inherit dark light; }
                else
                  {
                    dark = "";
                    light = "";
                  };
              cursorScript =
                let
                  cmd = "plasma-apply-cursortheme";
                in
                with cfg.themes.cursor;
                mkScript enable {
                  dark = "${cmd} ${dark}";
                  light = "${cmd} ${light}";
                };
            in
            {
              ${koiScriptDark} = {
                text = ''
                  #!/bin/sh
                  ${cursorScript.dark}
                '';
                executable = true;
              };
              ${koiScriptLight} = {
                text = ''
                  #!/bin/sh
                  ${cursorScript.light}
                '';
                executable = true;
              };
            };
        };
        programs.plasma = {
          configFile = {
            koirc = {
              # https://github.com/baduhai/Koi/blob/master/Development/Configuration/Samples/koirc.sample
              General = {
                current.persistent = true;
                notify = 0; # disabled
                schedule = 0; # disabled
                start-hidden = 2; # enabled
              };
              # Koi doesn't recognize these themes, if you press "save" in the app preferences
              # it overwrites with defaults. With the "immutable" option enabled for the keys
              # it doesn't recognize them anymore and says you have empty values.
              ColorScheme = with cfg.themes.colors; {
                enabled = enable;
                dark = dark;
                light = light;
              };
              Script = {
                enabled = cfg.themes.cursor.enable;
                dark = "${config.xdg.dataHome}/${koiScriptDark}";
                light = "${config.xdg.dataHome}/${koiScriptLight}";
              };
              Wallpaper.enabled = false;
              GTKTheme = with cfg.themes.gtk; {
                enabled = enable;
                dark = dark;
                light = light;
              };
              KonsoleProfile = with cfg.themes.konsole; {
                enabled = enable;
                dark = dark;
                light = light;
              };
              PlasmaStyle.enabled = false;
              KvantumStyle.enabled = false;
              IconTheme.enabled = false;
            };
          };
        }
        // (lib.optionalAttrs (!isNull cfg.shortcuts.toggle) {
          hotkeys.commands."koi-toggle-mode" = {
            comment = "Toggle light/dark mode (Koi)";
            key = cfg.shortcuts.toggle;
            command = "qdbus dev.baduhai.Koi /Koi local.KoiDbusInterface.toggleMode";
          };
        });
      };
  };
}
