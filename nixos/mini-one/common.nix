{ lib, ... }:

{
  options.myConfig = {
    user = lib.mkOption {
      type = lib.types.str;
      default = "mini-admin";
    };

    group = lib.mkOption {
      type = lib.types.str;
      default = "users";
    };

    work = lib.mkOption {
      type = lib.types.str;
      default = "/work";
    };
  };
}
