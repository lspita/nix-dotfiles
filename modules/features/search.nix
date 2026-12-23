{ lib, ...}: {
  den.schema.host.options.search = {
    engine = lib.mkOption {
      type = lib.types.enum [
        "google"
        "duckduckgo"
      ];
      default = "google";
      description = "Preferred search engine";
    };
  };
}
