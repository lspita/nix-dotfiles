{ lib, lib2, ... }:
{
  meta.programs.fzf.desktop = null;

  den.aspects.programs.fzf = rec {
    includes = [
      fd-integration
      bat-integration
    ];

    homeManager.programs.fzf.enable = true;

    fd-integration.homeManager =
      { config, pkgs, ... }:
      let
        fdPkg = pkgs.fd;
        fdBin = lib.getExe fdPkg;
        # https://github.com/junegunn/fzf?tab=readme-ov-file#respecting-gitignore
        fdFile = "${fdBin} --type f --strip-cwd-prefix";
        fdDir = "${fdBin} --type d --strip-cwd-prefix";
      in
      lib.mkIf (lib2.pkgs.isInstalled config fdPkg) {
        programs.fzf = {
          defaultCommand = fdFile;
          changeDirWidget.command = fdDir;
          fileWidget.command = fdFile;
        };
      };

    bat-integration.homeManager =
      { config, pkgs, ... }:
      let
        batPkg = pkgs.bat;
        batBin = lib.getExe batPkg;
      in
      lib.mkIf (lib2.pkgs.isInstalled config batPkg) {
        # https://github.com/sharkdp/bat#fzf
        programs.fzf.fileWidget.options = [
          "--preview '${batBin} --color=always --style=numbers --line-range=:500 {}'"
        ];
      };
  };
}
