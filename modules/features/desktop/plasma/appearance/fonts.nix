{ lib, lib2, ... }: {
  den.aspects.desktop.plasma.appearance.fonts.homeManager =
    { host, ... }:
    let
      mkFont =
        font:
        lib2.optionals.fmapNull (f: {
          family = f.name;
          pointSize = f.size;
        }) font;
      inherit (host.fonts) normal monospace;
    in
    {
      programs.plasma.fonts =

        {
          general = normal;
          fixedWidth = monospace;
          small = with lib2.fonts; normal |> withZoom 0.8 |> withRoundedSize;
          toolbar = normal;
          menu = normal;
          windowTitle = normal;
        }
        |> lib.mapAttrs (_: mkFont);
    };
}
