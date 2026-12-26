{ inputs, lib, ... }: {
  lib2.den = {
    aspects.type = with lib.types; either attrs (functionTo attrs);
  };

  imports = with inputs.den.flakeModules; [ default ];
}
