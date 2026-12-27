{
  meta,
  lib,
  lib2,
  ...
}:
{
  den.aspects.desktop.plasma.appearance =
    let
      wallpapersDataDir = "plasma/wallpapers";
      wallpaperPath = config: w: "${config.xdg.dataHome}/${wallpapersDataDir}/${w}";
    in
    rec {
      wallpaper =
        { host, ... }:
        let
          selected = lib2.assets.wallpapers.selected host;
        in
        lib.optionalAttrs (!isNull selected) {
          includes = [ wallpapers.${selected.id} ];

          homeManager =
            { config, ... }:
            let
              p = wallpaperPath config selected.id;
            in
            {
              programs.plasma = {
                workspace.wallpaper = p;
                kscreenlocker.appearance.wallpaper = p;
              };
            };
        };

      wallpapers = {
        includes = meta.assets.wallpapers |> builtins.attrValues |> map (w: wallpapers.${w.id});
      }
      // (
        meta.assets.wallpapers
        |> lib.mapAttrs (
          _: w:
          let
            wallpaperDir = "${wallpapersDataDir}/${w.id}";
            wallpaperFile =
              { path, size, ... }:
              let
                extension = lib2.fs.extension (toString path);
              in
              "${toString size.width}x${toString size.height}.${extension}";
          in
          {
            homeManager.xdg.dataFile = {
              "${wallpaperDir}/metadata.json".text = builtins.toJSON {
                KPackageStructure = "Plasma/Wallpaper";
                KPlugin = {
                  Id = w.id;
                  Name = w.name;
                };
                X-KDE-CrossFade = true;
                X-KDE-PlasmaImageWallpaper-AccentColor = lib2.assets.images.matchTag w {
                  light-dark = { light, dark }: {
                    Light = light.color;
                    Dark = dark.color;
                  };
                  regular = { color, ... }: color;
                };
              };
            }
            // (lib2.assets.images.matchTag w {
              light-dark = { light, dark }: {
                "${wallpaperDir}/contents/images/${wallpaperFile light}".source = light.path;
                "${wallpaperDir}/contents/images_dark/${wallpaperFile dark}".source = dark.path;
              };
              regular = data: {
                "${wallpaperDir}/contents/images/${wallpaperFile data}".source = data.path;
              };
            });
          }
        )
      );
    };
}
