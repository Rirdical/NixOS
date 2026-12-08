{ ... }:
{
  flake.modules.homeManager.frameloader =
    { pkgs, ... }:
    let
      frameloader = pkgs.appimageTools.wrapType2 {
        pname = "frameloader";
        version = "0.2.0";

        src = pkgs.fetchurl {
          url = "https://github.com/travelerdev/frameloader/releases/download/v0.2.0/Frameloader-linux-x86_64.AppImage";
          hash = "sha256-DwfrvhbAhTdWmZO7FFVq9idKOIM/CTXJAT5Ee3ik2EQ=";
        };
      };
    in
    {
      home.packages = [ frameloader ];

      xdg.desktopEntries.frameloader = {
        name = "Frameloader";
        comment = "Steam Frame application sideloader";
        exec = "${frameloader}/bin/frameloader";
        terminal = false;
        type = "Application";
        categories = [ "Utility" ];
      };
    };
}
