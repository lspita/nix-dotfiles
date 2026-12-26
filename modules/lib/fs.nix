{ lib, ... }: {
  lib2.fs = {
    basename = f: lib.strings.join "." (lib.lists.dropEnd 1 (lib.strings.splitString "." f));
    extension = f: builtins.head (lib.lists.takeEnd 1 (lib.strings.splitString "." f));
  };
}
