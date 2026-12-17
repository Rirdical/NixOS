{
  inputs,
  config,
  ...
}:
{
  flake.homeConfigurations.rirdicalVR = inputs.home-manager.lib.homeManagerConfiguration {
    pkgs = import inputs.nixpkgs {
      system = "aarch64-linux";
      config.allowUnfree = true;
    };
    extraSpecialArgs = { inherit inputs; };
    modules = [
      config.flake.modules.homeManager.rirdicalVR
    ];
  };

  flake.modules.homeManager.rirdicalVR = { pkgs, ... }: {
    imports = with config.flake.modules.homeManager; [
      # zen
      git
      fetch
      happ
      # frameloader
      # framecontrol
    ];

    home.username = "steamos";
    home.homeDirectory = "/home/steamos";
    home.stateVersion = "26.11";
    programs.home-manager.enable = true;

    home.packages = with pkgs; [
      git
      yazi
      fd
      ripgrep
      file
      jq
      btop
      bat
      herdr
      wget
      lsd
      zoxide
      kitty
      carapace
      fzf
      lazygit
    ];
  };
}
