{ pkgs, lib, config, hostName, ... }:
let
  p = config.programs;

  staticInit = name: cmd: pkgs.runCommand "zsh-init-${name}" { } ''
    export HOME=$TMPDIR
    ${cmd} > $out
  '';

  init = {
    starship = staticInit "starship" "${p.starship.package}/bin/starship init zsh --print-full-init";
    direnv = staticInit "direnv" "${p.direnv.package}/bin/direnv hook zsh";
    fzf = staticInit "fzf" "${p.fzf.package}/bin/fzf --zsh";
    atuin = staticInit "atuin" "${p.atuin.package}/bin/atuin init zsh ${lib.concatStringsSep " " p.atuin.flags}";
    zoxide = staticInit "zoxide" "${p.zoxide.package}/bin/zoxide init zsh ${lib.concatStringsSep " " p.zoxide.options}";
    nixShell = staticInit "any-nix-shell" "${pkgs.any-nix-shell}/bin/any-nix-shell zsh --info-right";
  };
in
{
  programs.zsh = {
    enable = true;

    # Se cargan diferidos (zsh-defer) en initContent
    syntaxHighlighting.enable = false;
    autosuggestion.enable = false;

    # zsh-autocomplete hace su propio (único) compinit y debe cargar primero
    enableCompletion = false;

    plugins = [
      {
        name = "zsh-autocomplete";
        src = "${pkgs.zsh-autocomplete}/share/zsh-autocomplete";
        file = "zsh-autocomplete.plugin.zsh";
      }
    ];

    history = {
      size = 10000;
      path = "$HOME/.zsh_history";
      ignoreDups = true;
      share = true;
    };

    shellAliases = {
      ll = "ls -alh";
      cat = "bat --paging=never";
      dev = "nix develop";

      fmt = "nix fmt /etc/nixos";
      check = "nix flake check /etc/nixos";
      lint = "statix check /etc/nixos && deadnix /etc/nixos";

      rebuild = "nh os switch /etc/nixos#${hostName}";
      boot = "nh os boot /etc/nixos#${hostName}";
      update = "sudo nix flake update --flake /etc/nixos";
      upgrade = "update && rebuild";
      gc = "nh clean all";
    };

    initContent = ''
      # Caelestia
      command cat ~/.local/state/caelestia/sequences.txt 2>/dev/null

      # Marcadores
      _mark_prompt_start() {
        printf '\e]133;A\e\\'
      }

      precmd_functions+=(_mark_prompt_start)

      bindkey "^[[1;5C" forward-word
      bindkey "^[[1;5D" backward-word
      bindkey "^[[3;5~" kill-word
      bindkey "^H" backward-kill-word
      setopt NO_CASE_GLOB

      [[ $TERM != dumb ]] && source ${init.starship}
      source ${init.direnv}

      if [[ -r ${pkgs.zsh-defer}/share/zsh-defer/zsh-defer.plugin.zsh ]]; then
        source ${pkgs.zsh-defer}/share/zsh-defer/zsh-defer.plugin.zsh
      else
        zsh-defer() { "$@" }
      fi

      zsh-defer source ${init.fzf}
      zsh-defer source ${init.atuin}
      zsh-defer source ${init.zoxide}
      zsh-defer source ${init.nixShell}
      zsh-defer source ${pkgs.zsh-autosuggestions}/share/zsh-autosuggestions/zsh-autosuggestions.zsh
      zsh-defer -c '(( $+functions[_zsh_autosuggest_start] )) && _zsh_autosuggest_start'
      zsh-defer source ${pkgs.zsh-syntax-highlighting}/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
    '';
  };

  programs = {
    fzf.enable = true;
    bat.enable = true;

    starship.enableZshIntegration = false;
    direnv.enableZshIntegration = false;
    fzf.enableZshIntegration = false;
    atuin.enableZshIntegration = false;
    zoxide.enableZshIntegration = false;
  };
}
