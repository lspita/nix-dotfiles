{ lib, den, ... }: {
  den.aspects.desktop.plasma.programs.konsole.themes.variantsTheme =
    {
      koiVariants ? null,
    }:
    name: schemePath: { host, ... }: {
      includes = [
        (den.aspects.desktop.plasma.programs.konsole.color-scheme name schemePath)
      ];

      koi.homeManager =
        lib.optionalAttrs
          (
            builtins.isAttrs koiVariants
            && koiVariants ? dark
            && koiVariants ? light
            && host.hasAspect den.aspects.desktop.plasma.programs.koi
          )
          {
            features.desktop.plasma.programs.koi.konsole = {
              inherit (koiVariants) dark light;
              enable = true;
            };
          };
    };
}
