{
  inputs,
  config,
  ...
}:
{
  flake.homeConfigurations.rirdicalVR = inputs.home-manager.lib.homeManagerConfiguration {
    specialArgs = { inherit inputs; };
    modules = [
      config.flake.modules.nixos.rirdicalVR
    ];
  };

  flake.modules.nixos.rirdicalVR = { pkgs, ... }: {
    imports =
      (with config.flake.modules.nixos; [
        # mx-master
        # luciole
        # nixcord
        # stylix
        # nixvim
        # zsh
        # base
        # happ
        # rirdical
      ])
      ++ [ inputs.home-manager.nixosModules.home-manager ];

    networking.hostName = "rirdicalVR";

    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      users.rirdical = {
        imports = with config.flake.modules.homeManager; [
          # zen
          # git
          # fetch
          # frameloader
          # framecontrol
        ];
        home.packages = with pkgs; [
          git
          yazi

        ];
        home.stateVersion = "26.11";
      };
    };
    #---------------------------------------------------------------
    # Misc
    #---------------------------------------------------------------
    #---------------------------------------------------------------
    # Services
    services = {
    };
    #---------------------------------------------------------------

    #---------------------------------------------------------------
    # Programs
    programs = {
    };
    #---------------------------------------------------------------

    #---------------------------------------------------------------
    environment.systemPackages = with pkgs; [
    ];
    #---------------------------------------------------------------
  };

}
