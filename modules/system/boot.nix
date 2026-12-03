{ pkgs, lib, inputs, ... }: {
  
  boot = {
    consoleLogLevel = 3;
    initrd = {
      kernelModules = [ "nvme" ];
      supportedFilesystems = [ "btrfs" ];
      # kernelModules = [ "amdgpu" ];
       
      compressor = "zstd";
      compressorArgs = [ "-19" "-T0" ];
    };

    kernelParams = [
      "quiet"
      "splash"
      "plymouth.use-simpledrm"
      "rd.systemd.show_status=auto"
      "udev.log_priority=3"
      "vt.global_cursor_default=0"

      "page_alloc.shuffle=1"
    ];

    kernelPackages = lib.mkDefault inputs.nix-cachyos-kernel.legacyPackages.${pkgs.stdenv.hostPlatform.system}.linuxPackages-cachyos-bore-lto;

    loader = {
      timeout = 0;

      systemd-boot = {
        enable = false;
      };

      efi.canTouchEfiVariables = true;
    };

    lanzaboote = {
      enable = true;
      pkiBundle = "/var/lib/sbctl";
      configurationLimit = 10;
    };

    tmp.cleanOnBoot = true;
  };

  boot.plymouth = {
    enable = true;
    theme = "sphere";
    themePackages = with pkgs; [
      (adi1090x-plymouth-themes.override {
        selected_themes = [ "sphere" ];
      })
    ];
  };

  security.protectKernelImage = false;
  security.lockKernelModules = false;
}
