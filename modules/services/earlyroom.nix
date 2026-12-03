{
  services.earlyoom = let
    avoid = builtins.concatStringsSep "|" [
      "Hyprland"
      "Xwayland"
      "quickshell"
      "caelestia"
      "ksecretd"
      "kwalletd6"
      "dbus"
      "systemd"
      "sshd"
      "ssh-agent"
      "gpg-agent"
      "cryptsetup"
      "zsh"
      "bash"
    ];

    prefer = builtins.concatStringsSep "|" [
      "Web Content"
      "Isolated Web Co"
      "zen"
      "chrom"
      "electron"
      "cc1plus"
      "rustc"
      "dotnet"
    ];
  in {
    enable = false;
    enableNotifications = true;

    freeMemThreshold = 5;
    freeMemKillThreshold = 2;
    freeSwapThreshold = 10;
    freeSwapKillThreshold = 5;

    extraArgs = [
      "--avoid"
      avoid
      "--prefer"
      prefer
    ];
  };
}
