{
  meta.programs.ffmpeg.desktop = null;

  den.aspects.programs.ffmpeg.homeManager = { pkgs, ... }: {
    home.packages = with pkgs; [ ffmpeg ];
  };
}
