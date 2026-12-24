{
  lib2.math = {
    floor = builtins.floor;
    ceil = builtins.ceil;
    round =
      x:
      let
        floored = builtins.floor x;
      in
      if (x - floored) >= 0.5 then builtins.ceil x else floored;
  };
}
