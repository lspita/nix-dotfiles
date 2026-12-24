{
  den,
  lib,
  lib2,
  inputs,
  ...
}:
{
  den.aspects.desktop.plasma = {
    includes = with den.aspects.desktop.plasma; [
      xdg
      accounts-integrations
      programs
      settings
      kwin
      shortcuts
      power
      krunner
      fonts
    ];

    nixos =
      {
        config,
        host,
        pkgs,
        ...
      }:
      {
        # https://wiki.nixos.org/wiki/KDE
        # https://nixos.wiki/wiki/KDE
        services.desktopManager.plasma6.enable = true;
        environment = with pkgs.kdePackages; {
          systemPackages = [
            # https://apps.kde.org/
            kcalc
            kcharselect
            kclock
            kcolorchooser
            kolourpaint
            ksystemlog
            isoimagewriter
            partitionmanager
            filelight
            kamoso
            krecorder
            kde-gtk-config
          ]
          ++ (lib.optional config.services.displayManager.sddm.enable sddm-kcm); # sddm settings integration
          plasma6.excludePackages =
            (lib.optionals (!isNull host.programs.terminal) [
              konsole
            ])
            ++ (lib.optionals (!isNull host.programs.fileManager) [
              dolphin
            ]);
        };
      };

    homeManager = {
      imports = [ inputs.plasma-manager.homeModules.plasma-manager ];
      config.programs.plasma = {
        enable = true;
        overrideConfig = true;
      };
    };

    xdg.homeManager =
      { pkgs, host, ... }:
      lib.optionalAttrs (host.hasAspect den.aspects.system.xdg) {
        features.system.xdg.portal.packages = with pkgs.kdePackages; [
          xdg-desktop-portal-kde
        ];
      };

    accounts-integrations.nixos = { pkgs, ... }: {
      environment.systemPackages = with pkgs.kdePackages; [
        # online accounts integration
        kaccounts-integration
        kaccounts-providers
        signond
        signon-kwallet-extension
        kio-gdrive
      ];
    };

    settings.homeManager = { host, ... }: {
      programs.plasma = {
        workspace = {
          enableMiddleClickPaste = false;
          splashScreen.theme = "org.kde.breeze.desktop";
        };
        input.keyboard = {
          layouts = [ { layout = host.locale.keyboard; } ];
          numlockOnStartup = "on";
        };
        session.sessionRestore.restoreOpenApplicationsOnLogin = "startWithEmptySession";

        searchPlugins.webSearchKeywords.default = host.search.engine;
        configFile.kded5rc.Module-browserintegrationreminder.autoload = false; # disable browser integration alert in system tray
      };
    };

    kwin.homeManager.programs.plasma = {
      kwin = {
        virtualDesktops = {
          number = 5;
          rows = 1;
        };
        cornerBarrier = false;
        edgeBarrier = 0;
        effects = {
          blur = {
            enable = true;
            strength = 8;
            noiseStrength = 3;
          };
          desktopSwitching.navigationWrapping = true;
          hideCursor = {
            enable = true;
            hideOnInactivity = 5;
            hideOnTyping = true;
          };
          shakeCursor.enable = true;
          translucency.enable = false;
        };
      };
      configFile.kwinrc = {
        Effect-overview = {
          FilterWindows = true; # false to make search in overview ignore windows
          BorderActivate = 9;
        };
        ElectricBorders = {
          TopLeft = "";
          Top = "";
          TopRight = "";
          Right = "";
          BottomRight = "";
          Bottom = "";
          BottomLeft = "";
          Left = "";
        };
      };
    };

    krunner.homeManager = { config, ... }: {
      options.features.desktop.plasma.krunner = {
        shortcuts.launch = lib2.plasma.shortcuts.mkOption { } "launch krunner";
      };
      config.programs.plasma =
        let
          cfg = config.features.desktop.plasma.krunner;
        in
        {
          krunner = {
            inherit (cfg) shortcuts;
            position = "center";
          };
          configFile.krunnerrc = {
            Plugins.krunner_webshortcutsEnabled = false;
            General.FeedbackDisabled = true; # disable crash report
          };
        };
    };

    fonts.homeManager =
      { host, ... }:
      let
        mkFont =
          font:
          lib2.optionals.fmapNull (f: {
            family = f.name;
            pointSize = f.size;
          }) font;
        inherit (host.fonts) normal monospace;
      in
      {
        programs.plasma.fonts =

          {
            general = normal;
            fixedWidth = monospace;
            small =
              with lib2.fonts;
              normal
              |> withZoom 0.8
              |> withFlooredSize;
            toolbar = normal;
            menu = normal;
            windowTitle = normal;
          }
          |> lib.mapAttrs (_: mkFont);
      };
  };
}
