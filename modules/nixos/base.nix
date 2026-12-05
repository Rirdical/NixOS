{
  flake.modules.nixos.base = { pkgs, ... }: {
    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];
    nixpkgs.config.allowUnfree = true;
    environment.variables.NIXPKGS_ALLOW_UNFREE = "1";
    nix.settings.pure-eval = false;

    #---------------------------------------------------------------
    # Time and shit
    time.timeZone = "Europe/Samara";
    services.xserver.xkb.layout = "us, ru";
    i18n.defaultLocale = "en_US.UTF-8";

    i18n.extraLocaleSettings = {
      LC_ADDRESS = "en_US.UTF-8";
      LC_IDENTIFICATION = "en_US.UTF-8";
      LC_MEASUREMENT = "en_US.UTF-8";
      LC_MONETARY = "en_US.UTF-8";
      LC_NAME = "en_US.UTF-8";
      LC_NUMERIC = "en_US.UTF-8";
      LC_PAPER = "en_US.UTF-8";
      LC_TELEPHONE = "en_US.UTF-8";
      LC_TIME = "en_US.UTF-8";
    };
    #---------------------------------------------------------------

    #---------------------------------------------------------------
    # Optimization and stuff
    nix.gc = {
      # Garbage collector
      automatic = true;
      dates = "daily";
      options = "--delete-older-than 7d";
    };

    nix.optimise = {
      automatic = true;
      dates = [ "weekly" ];
    };

    nix.settings.auto-optimise-store = true; # Nix store optimization

    # Keep boot entry limit aligned across bootloaders.
    boot.loader.systemd-boot.configurationLimit = 10;

    services.fwupd.enable = true; # auto drivers and firmware for peripherals
    services.fstrim.enable = true; # Good for SSD health
    #---------------------------------------------------------------

    #---------------------------------------------------------------
    # enable bluetooth and enable fastconnection
    hardware.bluetooth = {
      enable = true;
      powerOnBoot = true;
      settings = {
        General = {
          FastConnectable = "true";
          # Experimental = "true";
          # AlwaysPairable = "true";
        };
        Policy = {
          AutoEnable = "false";
        };
      };
    };
    #---------------------------------------------------------------

    #---------------------------------------------------------------
    # Network and stuff
    networking.networkmanager.enable = true;
    systemd.services.NetworkManager-wait-online.enable = false;
    #---------------------------------------------------------------

    #---------------------------------------------------------------
    # Audio and stuff
    services.pulseaudio.enable = false; # disable pulseaudio
    security.rtkit.enable = true; # high priority for audio

    services.pipewire = {
      # enable pipewire
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;

      wireplumber.extraConfig."99-keep-alsa-devices-awake" = {
        # no stutter with audio
        "monitor.alsa.rules" = [
          {
            matches = [
              { "node.name" = "~alsa_input.*"; }
            ];
            actions.update-props = {
              "session.suspend-timeout-seconds" = 0;
            };
          }
        ];
      };
    };
    #---------------------------------------------------------------

    #---------------------------------------------------------------
    # Bootloader and stuff
    boot = {
      loader = {
        efi.canTouchEfiVariables = true;
        systemd-boot.enable = true;
      };
      kernelPackages = pkgs.linuxPackages_latest;
      supportedFilesystems = [ "exfat" ];
    };
    #---------------------------------------------------------------

    #---------------------------------------------------------------
    # Misc
    environment.variables = {
      EDITOR = "nvim";
      VISUAL = "nvim";
    };
    fonts.packages = with pkgs; [
      nerd-fonts.jetbrains-mono
    ];
    security.polkit.enable = true;
    #---------------------------------------------------------------

    #---------------------------------------------------------------
    # Services
    services = {
      printing.enable = true;
      openssh.enable = true;
    };
    #---------------------------------------------------------------

    #---------------------------------------------------------------
    # Programs
    #---------------------------------------------------------------
    environment.systemPackages = with pkgs; [
      fd
      ripgrep
      file
      jq
      btop
      bat
      curl
      pipewire
      wireplumber
      herdr
      lazygit
      yazi
      wget
      kitty
      carapace
      fzf
      nh
      lsd
      zoxide
      polkit_gnome
    ];
  };
}
