{ config, inputs, lib, ... }:
{
  imports = [ inputs.nix-homebrew.darwinModules.nix-homebrew ];

  system.activationScripts.homebrew.text =
    let
      inherit (config.nix-homebrew) user group;
    in
    lib.mkOrder 750 ''
      #
      # Homebrew 7.0.15+ needs a libexec folder in its install folder to finish
      # setting up packages. nix-homebrew doesn't create it automatically yet.
      #
      /usr/bin/install -d -o ${user} -g ${group} -m 0775 ${config.homebrew.prefix}/libexec

      #
      # Update Homebrew here instead of with onActivation.autoUpdate. Auto-update
      # re-runs brew with a stripped PATH, so `brew bundle` can't find mas and
      # fails every Mac App Store app.
      #
      echo >&2 "Homebrew update..."
      sudo --user=${user} --set-home ${config.homebrew.prefix}/bin/brew update \
        || echo >&2 "warning: brew update failed, continuing"
    '';

  nix-homebrew = {
    enable = true;
    user = "kevin";
  };

  homebrew = {
    enable = true;
    onActivation.cleanup = "uninstall";
    onActivation.upgrade = true;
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
