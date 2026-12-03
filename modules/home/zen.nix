{ inputs, ... }:
{
  flake.modules.homeManager.zen = {
    imports = [ inputs.zen-browser.homeModules.twilight ];
    programs.zen-browser = {
      enable = true;
      setAsDefaultBrowser = true;
    };
  };
}
