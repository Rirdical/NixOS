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
}
# imports = [ inputs.happ-nix.nixosModules.default ];
# programs.happ = {
#   enable = true;
#   tunMode.enable = true;
# };
