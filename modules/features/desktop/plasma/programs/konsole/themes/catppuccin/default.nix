{ den, ... }: {
  den.aspects.desktop.plasma.programs.konsole.themes.catppuccin =
    { host, ... }:
    let
      scheme = if host.themes.catppuccin.flavor == "latte" then "latte" else "mocha";
      koiVariants = {
        dark = "catppuccin-mocha";
        latte = "catppuccin-latte";
      };
    in
    {
      includes = [
        (den.aspects.desktop.plasma.programs.konsole.themes.variantsTheme {
          inherit koiVariants;
        } "catppuccin-${scheme}" ./${scheme}.colorscheme)
      ];
    };
}
