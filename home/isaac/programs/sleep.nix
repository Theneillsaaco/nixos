{ pkgs, hostName, ... }: 
let 
  mode = if hostName == "lenovo" then "hibernate" else "suspend";
in {
  home.packages = [
    (pkgs.writeShellScriptBin "sleep-now" "exec systemctl ${mode}")
  ];
}
