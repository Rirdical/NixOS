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
      ++ [ ./_hardware-configuration.nix ];

    networking.hostName = "rirdicalLT";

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
      gnome-tweaks
    ];
    #---------------------------------------------------------------
  };

}
