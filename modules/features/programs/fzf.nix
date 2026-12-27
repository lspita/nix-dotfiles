{ lib, lib2, ... }:
{
  den.aspects.programs.fzf = rec {
    includes = [ fd-integration ];

    homeManager.programs.fzf.enable = true;

    fd-integration = {
      homeManager =
        { config, pkgs, ... }:
        let
          fdBin = lib.getExe pkgs.fd;
          # https://github.com/junegunn/fzf?tab=readme-ov-file#respecting-gitignore
          fdFile = "${fdBin} --type f --strip-cwd-prefix";
          fdDir = "${fdBin} --type d --strip-cwd-prefix";
        in
        lib.mkIf (lib2.pkgs.isInstalled config "fd") {
          programs.fzf = {
            defaultCommand = fdFile;
            changeDirWidget.command = fdDir;
            fileWidget.command = fdFile;
          };
        };
    };
  };
}
