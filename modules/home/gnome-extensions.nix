{ pkgs, ... }:
{
  flake.modules.homeManager.gnome-extensions = { pkgs, ... }: {
    programs.gnome-shell = {
      enable = true;
      extensions = with pkgs.gnomeExtensions; [
        { package = caffeine; }
        { package = blur-my-shell; }
        { package = user-themes; }
        { package = appindicator; }
      ];
    };
  };
}
