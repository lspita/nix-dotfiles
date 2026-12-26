{
  meta,
  lib,
  lib2,
  ...
}:
{
  options.meta.assets.wallpapers = lib.mkOption {
    type = lib.types.attrsOf (lib2.assets.images.imageType { });
    default = { };
    description = "Wallpapers collection";
  };

  config = {
    den.schema.host.options.wallpaper = lib.mkOption {
      type = with lib.types; nullOr (enum (builtins.attrNames meta.assets.wallpapers));
      default = null;
      description = "Wallpaper to use";
    };

    lib2.assets.wallpapers = {
      selected = host: lib2.optionals.fmapNull (w: meta.assets.wallpapers.${w}) host.wallpaper;
    };
  };
}
