{
  programs.git = {
    enable = true;

    ignores = [ ".direnv/" ".idea/" "result" "result-*" "node_modules/" "*.swp" ];

    settings = {
      user = {
        name = "Theneillsaaco";
        email = "isaacdepena18@gmail.com";
        signingkey = "~/.ssh/id_ed25519.pub";
      };

      gpg.format = "ssh";
      commit.gpgsign = true;

      init.defaultBranch = "master";

      pull.rebase = true;
      push.autoSetupRemote = true;

      rebase = {
        autosquash = true;
        autostash = true;
        updateRefs = true;
      };

      merge.conflictstyle = "zdiff3";
      commit.verbose = true;
      help.autocorrect = "prompt";

      diff = {
        algorithm = "histogram";
        colorMoved = "plain";
        mnemonicPrefix = true;
      };

      rerere = {
        enabled = true;
        autoupdate = true;
      };

      fetch.prune = true;
      branch.sort = "committerdate";
    };
  };
}
