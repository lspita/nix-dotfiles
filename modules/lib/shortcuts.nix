{ lib, ... }: {
  lib2.shortcuts = rec {
    type = with lib.types; listOf str;

    mkOption =
      opt: action:
      lib.mkOption (
        {
          type = lib.types.nullOr type;
          description = "Shortcut to ${action}";
        }
        // opt
      );
  };
}
