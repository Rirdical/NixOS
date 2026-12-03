{ config, inputs, ... }:
{
  flake.modules.nixos.rirdical = { pkgs, ... }: {
    imports = [ inputs.home-manager.nixosModules.home-manager ];
    users.users.rirdical = {
      initialPassword = " ";
      isNormalUser = true;
      extraGroups = [
        "ydotool"
        "video"
        "input"
        "render"
        "networkmanager"
        "docker"
        "disk"
        "root"
        "wheel"
      ];
      shell = pkgs.zsh;
    };
    system.stateVersion = "27.05";

    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      users.rirdical = {
        imports = with config.flake.modules.homeManager; [
          zen
          git
          fetch
        ];
        home.stateVersion = "26.11";
      };
    };

  };
}
