{ pkgs, inputs, hostName, ... }:
let
  cpu = if hostName == "lenovo" then "znver3" else "skylake";
  shell = inputs.caelestia-shell.packages.${pkgs.stdenv.hostPlatform.system}.with-cli;
in
{
  programs.caelestia = {
    enable = true;
    cli.enable = true;
    package = shell.override {
      stdenv = pkgs.stdenvAdapters.withCFlags [ "-march=${cpu}" ] pkgs.clangStdenv;
    };

    settings = {
      appearance = {
        deformScale = 1;

        transparency = {
          enabled = true;
          base = 0.85;
          layers = 0.8;
        };

        font = {
          scale = 1;
          clock = "Rubik";
          workspaces = "Rubik";

          body = {
            family = "Rubik";
          };
          mono = {
            family = "JetBrains Mono";
          };
          icon = {
            family = "Material Symbols Rounded";
          };
        };
      };

      general = {
        showOverFullscreen = false;
        mediaGifSpeedAdjustment = 300;
        sessionGifSpeed = 0.7;

        apps = {
          terminal = [ "foot" ];
          audio = [ "pwvucontrol" ];
          explorer = [ "dolphin" ];
        };

        idle = {
          lockBeforeSleep = true;
          inhibitWhenAudio = true;
          timeouts = [
            {
              timeout = 180;
              idleAction = "lock";
              inhibitWhenAudio = true;
              respectInhibitors = true;
            }
            {
              timeout = 300;
              idleAction = "dpms off";
              returnAction = "dpms on";
            }
          ];
        };
      };

      bar = {
        persistent = true;
        showOnHover = true;
        dragThreshold = 20;

        workspaces = {
          shown = 5;
          activeIndicator = true;
          occupiedBg = false;
          showWindows = true;
          showWindowsOnSpecialWorkspaces = true;
          maxWindowIcons = 5;
          activeTrail = true;
          showUnoccupied = false;

          # special icons
          specialWorkspaceIcons = [ { name = "steam"; icon = "sports_esports"; } ];
          windowIcons = [ { regex = "steam(_app_(default|[0-9]+))?"; icon = "sports_esports"; } ];
        };

        activeWindow = {
          showOnHover = false;
        };

        clock = {
          background = true;
          showDate = true;
        };

        statusIcons = [
          { id = "lockStatus"; enabled = false; }
          { id = "microphone"; enabled = false; }
          { id = "kbLayout"; enabled = false; }
          { id = "network"; enabled = true; }
          { id = "audio"; enabled = true; }
          { id = "bluetooth"; enabled = true; }
          { id = "battery"; enabled = true; }
        ];

        scrollActions = {
          volume = true;
          workspaces = true;
          brightness = true;
        };

        # Iconos pequenos
        tray = {
          background = false;
          compact = true;
          recolour = false;
        };
      };

      dashboard = {
        enabled = true;
        showOnHover = true;
      };

      launcher = {
        enabled = true;
        showOnHover = false;
        maxShown = 7;
        maxWallpapers = 9;
        specialPrefix = "@";
        actionPrefix = ">";
        enableDangerousActions = false;
      };

      lock = {
        enableSessionControls = true;
      };

      notifs = {
        expire = true;
        fullscreen = "On";
        defaultExpireTimeout = 3000;
        fullscreenExpireTimeout = 2000;
        clearThreshold = 0.3;
        expandThreshold = 20;
        actionOnClick = false;
        groupPreviewNum = 3;
        openExpanded = false;
      };

      osd.hideDelay = 2000;

      services = {
        weatherUnits = "Celsius";
        sensorUnits = "Celsius";
        clockFormat = "TwentyFourHour";
        playerAliases = [{ from = "com.github.th-ch.youtube-music"; to = "YT Music"; }];
        gpuType = "Auto";
        dataUnits = "Decimal";
        defaultPlayer = "Kyuto";
      };

      session = {
        enabled = true;
        dragThreshold = 30;
        vimKeybinds = false;

        commands = {
          logout = [ "logout" ];
          shutdown = [ "poweroff" ];
          reboot = [ "reboot" ];
          hibernate = [ "systemctl" "hibernate" ];
        };
      };

      background = {
        wallpaperTransition = "inkSplash";

        desktopClock = {
          enabled = true;
          position = "bottom-right";
          scale = 1.0;
        };
      };
    };

    systemd = {
      enable = false;
      target = "graphical-session.target";
      environment = [];
    };
  };
}
