{
  den,
  lib,
  lib2,
  ...
}:
{
  den.aspects.shell.bash.blesh = {
    includes = with den.aspects.shell.bash.blesh; [ shellrc ];

    homeManager = { config, pkgs, ... }: {
      home = {
        packages = with pkgs; [ blesh ];
        file.".blerc".text =

          # https://github.com/akinomyoga/ble.sh/blob/master/blerc.template
          ''
            ${lib.strings.optionalString (lib2.pkgs.isInstalled config pkgs.fzf)
              # https://github.com/akinomyoga/ble.sh#fzf-integration
              ''
                # Note: If you want to combine fzf-completion with bash_completion, you need to
                # load bash_completion earlier than fzf-completion.  This is required
                # regardless of whether to use ble.sh or not.
                # source /etc/profile.d/bash_completion.sh

                ble-import -d integration/fzf-completion
                ble-import -d integration/fzf-key-bindings
              ''
            }

            # Disable auto-menu without tab
            bleopt complete_auto_menu=
          '';
      };
    };

    shellrc =
      let
        shellAspect = den.aspects.shell;
      in
      {
        includes = [ shellAspect ];
        homeManager =
          { host, ... }:
          lib.optionalAttrs (host.hasAspect shellAspect) {
            features.shell.rc = lib.mkMerge [
              (lib.mkBefore [ ''[[ $- == *i* ]] && source -- "$(blesh-share)"/ble.sh --attach=none'' ])
              (lib.mkAfter [ "[[ ! \${BLE_VERSION-} ]] || ble-attach" ])
            ];
          };
      };
  };
}
