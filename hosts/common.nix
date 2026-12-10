{ myLib, ... }:{
  imports = [
    ../modules/services/openssl/oqs-provider.nix
  ]
  ++ myLib.importDir ../modules/system
  ++ myLib.importDir ../modules/programs
  ++ myLib.importDir ../modules/services
  ++ myLib.importDir ../modules/desktop
  ++ myLib.importDir ../packages;

  
  nixpkgs.config.allowUnfree = true;
  
  programs.fuse.userAllowOther = true;
  programs.appimage.enable = true;
  programs.appimage.binfmt = true;
  programs.gamemode.enable = true;

  services.flatpak.enable = true;
  security.openssl.oqs-provider.enable = true;

  programs.zsh = {
    enable = true;
    enableGlobalCompInit = false;
    promptInit = "";
  };
  
  # temporal fix
  nixpkgs.config = {
    problems.handlers = {
      "gtk+".broken = "warn"; # O "ignore" para silenciarlo por completo
    };
  };

  environment.variables.NIXOS_OZONE_WL = "1";
}