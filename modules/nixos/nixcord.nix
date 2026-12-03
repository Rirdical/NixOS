{ ... }: {
  flake.modules.nixos.nixcord = { inputs, ... }: {
    imports = [ inputs.nixcord.nixosModules.nixcord ];
    programs.nixcord = {
      enable = true;
      user = "Rirdical";
      discord.vencord.enable = true;
      config.plugins.hideMedia.enable = true;
    };
  };
}
