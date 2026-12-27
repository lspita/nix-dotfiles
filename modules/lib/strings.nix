{ lib, ... }: {
  lib2.strings = {
    toPascalCase =
      s:
      let
        len = builtins.stringLength s;
        camelCase = lib.toCamelCase s;
        firstChar = if len == 0 then "" else builtins.substring 0 1 camelCase;
        rest = if len < 2 then "" else builtins.substring 1 (-1) camelCase;
      in
      (lib.toUpper firstChar) + rest;
  };
}
