{ pkgs, ... }:
{
  home.packages = [
    pkgs.hexyl
    pkgs.jq
    pkgs.mosh
    pkgs.xh
    pkgs.yazi
  ];

  programs.bat.enable = true;

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  programs.eza.enable = true;

  programs.fd.enable = true;

  programs.fzf.enable = true;

  programs.ripgrep.enable = true;
}
