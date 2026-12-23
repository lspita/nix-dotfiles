{ lib, ...}: {
  den.schema.host.options.search = {
    engine = lib.mkOption {
      type = with lib.types; nullOr (enum [
        "google"
        "duckduckgo"
      ]);
      default = null;
      description = "Preferred search engine";
    };
  };
}
