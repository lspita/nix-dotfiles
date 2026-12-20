{
  meta.assets.wallpapers.nix-catppuccin = {
    name = "Nix (Catppuccin)";
    image.light-dark = {
      light = {
        path = ./light.png;
        color = "#c0d2f6";
        size = {
          width = 3840;
          height = 2160;
        };
      };
      dark = {
        path = ./dark.png;
        color = "#313244";
        size = {
          width = 3840;
          height = 2160;
        };
      };
    };
  };
}
