{
  inputs,
  config,
  ...
}:
{
  flake.nixosConfigurations.rirdicalPC = inputs.nixpkgs.lib.nixosSystem {
    specialArgs = { inherit inputs; };
    modules = [
      config.flake.modules.nixos.rirdicalPC
      inputs.disko.nixosModules.disko
      ./_disko.nix
    ];
  };

  flake.modules.nixos.rirdicalPC = { pkgs, ... }: {
    imports =
      (with config.flake.modules.nixos; [
        mx-master
        luciole
        nixcord
        stylix
        nixvim
        zsh
        base
        happ
        rirdical
      ])
      ++ [ ./_hardware-configuration.nix ]
      ++ [ inputs.home-manager.nixosModules.home-manager ];

    networking.hostName = "rirdicalPC";

    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      users.rirdical = {
        imports = with config.flake.modules.homeManager; [
          zen
          git
          fetch
          frameloader
          framecontrol
        ];
        home.stateVersion = "26.11";
      };
    };
    #---------------------------------------------------------------
    # Misc
    xdg.portal = {
      enable = true;
      extraPortals = [
        inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
        pkgs.xdg-desktop-portal-gtk
      ];
      config.common = {
        default = [ "gtk" ];
        "org.freedesktop.impl.portal.FileChooser" = [
          "luciole"
          "gtk"
        ];
      };
    };
    hardware.steam-hardware.enable = true;
    hardware.enableRedistributableFirmware = true;

    #---------------------------------------------------------------
    #---------------------------------------------------------------
    # Services
    services = {
      displayManager.noctalia-greeter = {
        enable = true;
        settings = {
          cursor.size = 24;
          keyboard.layout = "us";
        };
        cursorTheme = {
          package = pkgs.bibata-cursors;
          name = "Bibata-Modern-Ice";
        };
      };
      udisks2.enable = true;
      devmon.enable = true;
      flatpak.enable = true;
      xserver.videoDriver = "amdgpu";

    };
    #---------------------------------------------------------------

    #---------------------------------------------------------------
    # Programs
    programs = {
      steam = {
        enable = true;
        remotePlay.openFirewall = true;
      };
      umbriel.enable = true;
      xwayland.enable = true;
      appimage.enable = true;
      gamemode.enable = true;
      # services.sunshine = {
      #   enable = true;
      #   autoStart = true;
      #   openFirewall = true;
      #   capSysAdmin = false;
      # };
    };
    #---------------------------------------------------------------

    #---------------------------------------------------------------
    environment.systemPackages = with pkgs; [
      iw
      noctalia
      bibata-cursors
      wine64Packages.stableFull
      winetricks
      protontricks
      docker-compose
      xwayland-satellite
      nextcloud-client
      qt6Packages.qt6ct
      libsForQt5.qt5ct
      mpv
      nwg-look
      obsidian
      gdu
      easyeffects
      ffmpeg
      ffmpegthumbnailer
      ffmpeg-headless
      webp-pixbuf-loader
      swayimg
      nomacs
      lmstudio
      intiface-central
      unrar
      nodejs
      rocmPackages.rocm-smi
      radeontop
      localsend
      usbutils
      exfatprogs
      telegram-desktop
      p7zip
      unzip
      zip
      kdePackages.ark
      vimhjkl
      satty
      wl-clipboard
      # discord
      python3
      papirus-icon-theme
    ];
    #---------------------------------------------------------------
  };

}
