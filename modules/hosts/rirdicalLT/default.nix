{
  inputs,
  config,
  ...
}:
{
  flake.nixosConfigurations.rirdicalLT = inputs.nixpkgs.lib.nixosSystem {
    specialArgs = { inherit inputs; };
    modules = [ config.flake.modules.nixos.rirdicalLT ];
  };

  flake.modules.nixos.rirdicalLT = { pkgs, ... }: {
    imports =
      (with config.flake.modules.nixos; [
        stylix
        nixvim
        zsh
        base
        happ
        rirdical
      ])
      ++ [ ./_hardware-configuration.nix ]
      ++ [ inputs.home-manager.nixosModules.home-manager ];

    networking.hostName = "rirdicalLT";

    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      users.rirdical = {
        imports = with config.flake.modules.homeManager; [
          zen
          git
          fetch
          gnome-extensions
        ];
        home.stateVersion = "26.11";
      };
    };
    #---------------------------------------------------------------
    # Misc
    hardware.enableRedistributableFirmware = true;
    hardware.cpu.intel.updateMicrocode = true;
    hardware.graphics = {
      enable = true;
      extraPackages = with pkgs; [ intel-media-driver ]; # video acceleration
    };
    services.fprintd.enable = true;
    hardware.sensor.iio.enable = true;
    services.thermald.enable = true;
    services.power-profiles-daemon.enable = true;

    virtualisation.waydroid.enable = true;
    virtualisation.waydroid.package = pkgs.waydroid-nftables;

    networking.nftables.enable = true;
    networking.firewall.trustedInterfaces = [ "waydroid" ];
    boot.kernel.sysctl."net.ipv4.ip_forward" = 1;
    hardware.bluetooth = {
      settings = {
        Policy = {
          AutoEnable = "false";
        };
      };
    };
    #---------------------------------------------------------------

    #---------------------------------------------------------------
    # Services
    services = {
      displayManager.gdm.enable = true;
      desktopManager.gnome.enable = true;
    };
    #---------------------------------------------------------------

    #---------------------------------------------------------------
    #---------------------------------------------------------------

    #---------------------------------------------------------------
    environment.systemPackages = with pkgs; [
      vimhjkl
      gnome-tweaks
    ];
    #---------------------------------------------------------------
  };

}
