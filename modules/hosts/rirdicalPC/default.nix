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
      ++ [ ./_hardware-configuration.nix ];

    networking.hostName = "rirdicalPC";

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

    security.polkit.enable = true;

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
      steam.enable = true;
      umbriel.enable = true;
      xwayland.enable = true;
      appimage.enable = true;
      gamemode.enable = true;
    };
    #---------------------------------------------------------------

    #---------------------------------------------------------------
    environment.systemPackages = with pkgs; [
      noctalia
    ];
    #---------------------------------------------------------------
  };

}
