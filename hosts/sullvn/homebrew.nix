{ inputs, ... }:
{
  imports = [ inputs.nix-homebrew.darwinModules.nix-homebrew ];

  nix-homebrew = {
    enable = true;
    user = "kevin";
  };

  homebrew = {
    enable = true;
    onActivation.cleanup = "uninstall";
    taps = [
      {
        name = "jundot/omlx";
        clone_target = "https://github.com/jundot/omlx";
      }
    ];
    brews = [ "jundot/omlx/omlx" ];
    casks = [
      "firefox@developer-edition"
      "ghostty"
      "google-chrome"
      "nvidia-geforce-now"
      "proton-mail-bridge"
      "tailscale-app"
    ];
    # Cleanup removes App Store apps not listed here
    masApps = {
      Bitwarden = 1352778147;
      "Draw Things" = 6444050820;
      Pages = 361309726;
      "Wipr 2" = 1662217862;
    };
  };
}
