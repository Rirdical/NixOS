{
  flake.modules.homeManager.git = {
    programs.git = {
      enable = true;
      settings = {
        user.name = "Rirdical";
        user.email = "ravilziatdinovbk.ru@gmail.com";
        init.defaultBranch = "main";
      };
    };
  };
}
