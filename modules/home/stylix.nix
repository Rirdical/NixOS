{ inputs, ... }:
{
  flake.modules.nixos.stylix = { pkgs, ... }: {
    imports = [ inputs.stylix.nixosModules.stylix ];

    #Stylix
    stylix = {
      enable = true;
      polarity = "dark";
      autoEnable = true;
      base16Scheme = "${pkgs.base16-schemes}/share/themes/eldritch.yaml";

      targets = {
        gtk.enable = true;
        qt.enable = true;
        gnome.enable = true;
      };
    };
  };
}
