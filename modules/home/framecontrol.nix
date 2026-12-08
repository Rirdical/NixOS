{ ... }:
{
  flake.modules.homeManager.framecontrol =
    { pkgs, ... }:
    let
      framecontrol = pkgs.appimageTools.wrapType2 {
        pname = "framecontrol";
        version = "0.2.0";

        src = pkgs.fetchurl {
          url = "https://github.com/saphid/frame-control/releases/download/v0.4.62/Frame-Control-linux-x86_64.AppImage";
          hash = "sha256:fd15775d34325db0fbb7b412e135b38d52db642c77908b6461e5c7f5a738822a";
        };
      };
    in
    {
      home.packages = [ framecontrol ];

      xdg.desktopEntries.framecontrol = {
        name = "framecontrol";
        comment = "Manage your Valve Steam Frame from your computer.";
        exec = "${framecontrol}/bin/framecontrol";
        terminal = false;
        type = "Application";
        categories = [ "Utility" ];
      };
    };
}
