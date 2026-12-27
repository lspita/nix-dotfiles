{ den, ... }: {
  den.aspects.desktop.plasma.appearance.includes = with den.aspects.desktop.plasma.appearance; [
    fonts
    panels
    theme
    wallpaper
    wallpapers
  ];
}
