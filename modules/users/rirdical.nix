{ config, inputs, ... }:
{
  flake.modules.nixos.rirdical = { pkgs, ... }: {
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

  };
}
