{ inputs, ... }:
{
  flake.modules.nixos.happ = {
    imports = [
      (inputs.happ + "/happ-module.nix")
    ];
    services.happ = {
      enable = true;
      forceXwayland = true;
      forceSoftwareRendering = true;
    };
  };
  flake.modules.homeManager.happ = {
    imports = [
      (inputs.happ + "/happ-module.nix")
    ];
    services.happ = {
      enable = true;
      forceXwayland = true;
      forceSoftwareRendering = true;
    };
  };
}
