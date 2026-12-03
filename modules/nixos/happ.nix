{ inputs, ... }:
{
  flake.modules.nixos.happ = {
    imports = [ inputs.happ-nix.nixosModules.default ];
    programs.happ = {
      enable = true;
      tunMode.enable = true;
    };
  };
}
