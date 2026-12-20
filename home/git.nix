{
  programs.git = {
    enable = true;

    lfs.enable = true;

    settings = {
      user.name = "Kevin Sullivan";
      user.email = "kevin@sull.vn";
      merge.conflictStyle = "zdiff3";
    };
  };

  programs.delta = {
    enable = true;
    enableGitIntegration = true;
    options = {
      syntax-theme = "zenburn";
      dark = true;
      navigate = true;
      side-by-side = true;
    };
  };
}
