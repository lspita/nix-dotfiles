{ lib, lib2, ... }: {
  meta.programs.git.desktop = null;

  den.aspects.programs.git.homeManager =
    { config, lib-hm, user, ... }:
    let
      attributesConfigPath = "git/attributes";
      homeDir = lib2.dotfiles.homeDir config user;
    in
    {
      # https://github.com/ryan4yin/nix-config/blob/5d55f4261d8f381586fd480ca546d2e037967d26/home/base/core/git.nix#L16-L24
      # `programs.git` will generate the config file: ~/.config/git/config
      # to make git use this config file, `~/.gitconfig` should not exist!
      #
      #    https://git-scm.com/docs/git-config#Documentation/git-config.txt---global
      home.activation.backupExistingGitconfig =
        let
          configFile = "${homeDir}/.gitconfig";
          configBackup = "${configFile}.backup";
        in
        lib-hm.dag.entryAfter [ "writeBoundary" ] ''
          if [[ -e ${configFile} ]]; then
            run mv $VERBOSE_ARG ${configFile} ${configBackup}
          fi
        '';

      programs.git = {
        enable = true;
        settings = {
          user =
            (lib.optionalAttrs (!isNull user.fullName) {
              name = user.fullName;
            })
            // (lib.optionalAttrs (!isNull user.email) {
              email = user.email;
            });
          init.defaultBranch = "main";
          pull.rebase = false;
          core.attributesfile = "${config.xdg.configHome}/${attributesConfigPath}";
        };
      };
      xdg.configFile.${attributesConfigPath}.text = ''
        * text=auto eol=lf
        *.[cC][mM][dD] text eol=crlf
        *.[bB][aA][tT] text eol=crlf
        *.[pP][sS]1 text eol=crlf
      '';
    };
}
