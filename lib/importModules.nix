{ lib }: {
  
  # Non-recursive by design: builtins.readDir only lists the immediate
  # entries of `dir`, and `t == "regular"` filters out subdirectories
  # entirely. So modules/deprecated/ and home/isaac/config/old/ are never
  # picked up unless importDir is called directly on those paths — which it
  # isn't anywhere in this repo. Confirmed safe; no exclusion logic needed.
  importDir = dir:
    builtins.readDir dir
    |> lib.filterAttrs (n: t: t == "regular" && lib.hasSuffix ".nix" n)
    |> builtins.attrNames
    |> map (n: dir + "/${n}");
}
