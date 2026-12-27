{
  den,
  lib,
  lib2,
  ...
}:
let
  programType = lib.types.submodule (
    { config, name, ... }: {
      options = {
        exec = lib.mkOption {
          type = lib.types.str;
          default = name;
          description = "Executable name";
        };
        desktop = lib.mkOption {
          type = with lib.types; nullOr str;
          default = "${config.exec}.desktop";
          description = "Desktop file name";
        };
        aspect = lib.mkOption {
          type = lib2.den.aspects.type;
          default = den.aspects.programs.${name} or { };
          description = "Program aspect";
        };
      };
    }
  );
in
{
  options.meta = {
    programs = lib.mkOption {
      type = lib.types.attrsOf programType;
      default = { };
      description = "Collection of programs metadata";
    };
    apps = lib.mkOption {
      type = with lib.types; attrsOf (attrsOf programType);
      default = { };
      description = "Collection of default apps";
    };
  };

  config.den = {
    schema.host.options.programs =
      let
        mkProgramOption =
          category:
          lib.mkOption {
            type = lib.types.nullOr programType;
            default = null;
            description = "Default ${category} app";
          };
      in
      {
        terminal = mkProgramOption "terminal";
        browser = mkProgramOption "browser";
        fileManager = mkProgramOption "file manager";
        editor = mkProgramOption "editor";
        terminalEditor = mkProgramOption "terminal editor";
        music = mkProgramOption "music";
        mail = mkProgramOption "mail";
        pdf = mkProgramOption "pdf viewer";
        image = mkProgramOption "image viewer";
        audio = mkProgramOption "audio player";
        video = mkProgramOption "video player";
      };

    aspects.programs.environment.homeManager =
      { host, ... }:
      let
        inherit (host.programs) terminalEditor browser;
      in
      {
        home.sessionVariables = (
          lib.optionalAttrs (!isNull terminalEditor) {
            EDITOR = terminalEditor.exec;
            VISUAL = terminalEditor.exec;
          }
        ) // (
          lib.optionalAttrs (!isNull browser) {
            BROWSER = browser.exec;
          }
        );
      };
  };
}
