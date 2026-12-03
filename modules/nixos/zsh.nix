{ ... }: {
  flake.modules.nixos.zsh = { ... }: {
    programs.zsh = {
      enable = true;
      autosuggestions.enable = true;
      syntaxHighlighting.enable = true;
      enableCompletion = true;
      shellAliases = {
        cd = "z";
        ls = "lsd";
        letsgo = "nh os switch ~/.nix -H";

      };
      interactiveShellInit = ''
        function y() {
          local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
          yazi "$@" --cwd-file="$tmp"
          IFS= read -r -d ''' cwd < "$tmp"
          [ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && builtin cd -- "$cwd"
          rm -f -- "$tmp"
        }
        source <(carapace _carapace)
        source <(fzf --zsh)
        eval "$(zoxide init zsh)"
      '';
    };
    programs.starship.enable = true;
  };
}
