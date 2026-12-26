{
  den,
  meta,
  lib,
  lib2,
  ...
}:
{
  meta.apps.plasma = {
    editor = meta.programs.kwrite;
    fileManager = meta.programs.dolphin;
    terminal = meta.programs.konsole;
  };

  den.aspects.desktop.plasma.programs =
    let
      inherit (meta.apps) plasma;
      replacementProgramAspect =
        host: p:
        lib.optionalAttrs (isNull host.programs.${p}) {
          includes = [ plasma.${p}.aspect ];
        };
    in
    {
      includes = with den.aspects.desktop.plasma.programs; [
        file-manager
        editor
        terminal
        plasma-keyboard
        koi-defaults
      ];

      nixos = { pkgs, ... }: {
        environment.plasma6.excludePackages = with pkgs.kdePackages; [
          konsole
          kate
          dolphin
        ];
      };

      file-manager = { host, ... }: replacementProgramAspect host "fileManager";

      editor.includes = [ plasma.editor.aspect ];

      terminal = { host, ... }: {
        includes = [ (replacementProgramAspect host "terminal") ];
        homeManager.programs.plasma.configFile.kdeglobals.General =
          let
            terminal = lib2.optionals.getOrDefault plasma.terminal.meta host.programs.terminal;
          in
          {
            TerminalApplication = terminal.exec;
          }
          // (lib.optionalAttrs (!isNull terminal.desktop) {
            TerminalService = terminal.desktop;
          });
      };

      koi-defaults =
        let
          koiAspect = den.aspects.desktop.plasma.programs.koi;
        in
        {
          includes = [ koiAspect ];
          homeManager =
            { host, ... }:
            lib.optionalAttrs (host.hasAspect koiAspect) {
              features.desktop.plasma.programs.koi = {
                shortcuts.toggle = [
                  "Meta"
                  "F5"
                ];
              };
            };
        };
    };
}
