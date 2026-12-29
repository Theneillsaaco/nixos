{ pkgs, inputs, hostName, ... }:
let
  system = pkgs.stdenv.hostPlatform.system;
  cpu = if hostName == "lenovo" then "znver3" else "skylake";
  ktabletop = inputs.ktabletop.packages.${system}.default;
in
{
  home.packages = [
    (pkgs.obsidian.override {
      commandLineArgs = [ "--password-store=kwallet6" ];
    })

    inputs.kyuto.packages.${system}.default
    (ktabletop.overrideAttrs (old: {
      env = (old.env or { }) // {
        NIX_CFLAGS_COMPILE =
          toString (old.env.NIX_CFLAGS_COMPILE or "") + " -march=${cpu}";
      };
    }))

    inputs.kyuto.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.app-manager.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.mocktail.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.zinc.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}