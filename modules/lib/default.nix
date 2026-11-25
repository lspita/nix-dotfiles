{ lib, ... }: {
  options.lib2 = lib.mkOption {
    type = with lib.types; either (attrsOf attrs) attrs;
    default = { };
    description = "Custom library functions";
  };
}
