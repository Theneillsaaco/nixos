{ pkgs, inputs, username, myLib, stateVersion ? "25.11", ... }: {
  home = {
    inherit username;
    homeDirectory = "/home/${username}";
    inherit stateVersion;
  };

  programs.home-manager.enable = true;

  imports = [
    inputs.zinc.homeManagerModules.default
    inputs.caelestia-shell.homeManagerModules.default
    inputs.zen-browser.homeModules.default
    inputs.nix-index-database.homeModules.nix-index
    ./isaac/programs/hyprland/default.nix
  ]
  ++ myLib.importDir ./isaac/programs
  ++ myLib.importDir ./isaac/config;

  programs.nix-index.enable = true;
  programs.nix-index-database.comma.enable = true;

  # Home packages
  home.packages = with pkgs; [
    # Wayland utils
    cliphist
    wl-clipboard
    wlr-randr
    wayland-utils

    # Hyprland utils
    hyprshot
    hyprpicker
    hyprpolkitagent

    # Misc
    dconf
    glib
  ];
}
