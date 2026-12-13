{ config, inputs, lib, ... }:
{
  imports = [ inputs.nix-homebrew.darwinModules.nix-homebrew ];

  #
  # Homebrew 7.0.15+ needs a libexec folder in its install folder to finish
  # setting up packages. nix-homebrew doesn't create it automatically yet.
  #
  system.activationScripts.homebrew.text =
    let
      inherit (config.nix-homebrew) user group;
    in
    lib.mkOrder 750 ''
      /usr/bin/install -d -o ${user} -g ${group} -m 0775 ${config.homebrew.prefix}/libexec
    '';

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
    brews = [
      {
        name = "jundot/omlx/omlx";
        args = [ "with-custom-kernel" ];
      }
    ];
    casks = [
      "firefox@developer-edition"
      "ghostty"
      "google-chrome"
      "nvidia-geforce-now"
      "proton-mail-bridge"
      "protonvpn"
      "tailscale-app"
    ];
    # Cleanup removes App Store apps not listed here
    masApps = {
      Bitwarden = 1352778147;
      "Draw Things" = 6444050820;
      Pages = 361309726;
      "Wipr 2" = 1662217862;
      Xcode = 497799835;
    };
  };
}
