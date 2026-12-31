{
  inputs,
  den,
  lib,
  ...
}:
{
  # https://nix-community.github.io/home-manager/nix-flakes/flake-parts.html#flake-parts-module
  imports = [ inputs.home-manager.flakeModules.home-manager ];

  den.aspects.home-manager = rec {
    includes = [ aliases ];

    os.home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      backupFileExtension = "hmbackup";
    };

    homeManager = { lib, ... }: {
      _module.args.lib-hm = lib.hm;
    };

    aliases =
      let
        shellAspect = den.aspects.shell;
      in
      {
        includes = [ shellAspect ];
        homeManager =
          {
            host,
            osConfig ? { },
            ...
          }:
          lib.optionalAttrs (lib.traceVal (host.hasAspect shellAspect)) (
            let
              backupFileExtension = osConfig.home-manager.backupFileExtension or null;
              backupExt = if isNull backupFileExtension then "" else backupFileExtension;
            in
            {
              features.shell.rc =
                (lib.optional (builtins.stringLength backupExt > 0) ''
                  clean-home-backups() {
                    local dir=''${1:-"$HOME"}
                    find $dir -name '*.${backupExt}' -print -exec rm -rf '{}' \; 2>/dev/null
                    return 0
                  }
                '')
                ++ [
                  ''
                    reload-home-profile() {
                      unset __HM_SESS_VARS_SOURCED && source ~/.profile
                    }
                  ''
                ];
            }
          );
      };
  };
}
