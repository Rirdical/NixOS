{ inputs, ... }:
{
  flake.modules.nixos.mx-master = { ... }: {
    imports = [ inputs.juhradial-mx.nixosModules.default ];
    services.juhradial-mx.enable = true;
    programs.ydotool.enable = true;
  };
}
