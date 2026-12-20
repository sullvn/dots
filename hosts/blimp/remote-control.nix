{
  config,
  inputs,
  lib,
  pkgs,
  ...
}:

let
  llm-agents = inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system};
  codex-pair = pkgs.writers.writeJSBin "codex-pair" { } (builtins.readFile ./codex-pair.js);
  workDir = "${config.home.homeDirectory}/sull.vn";

  mkBridge =
    {
      description,
      command,
      unit ? { },
      service ? { },
    }:
    {
      Unit = {
        Description = description;
        After = [ "ssh-agent.service" ];
        Wants = [ "ssh-agent.service" ];

        # Don't break the active bridge during NixOS rebuild
        X-SwitchMethod = "keep-old";
      }
      // unit;

      Service = {
        Type = "exec";
        WorkingDirectory = workDir;
        ExecStart = "${lib.getExe config.programs.direnv.package} exec ${workDir} ${command}";
        Environment = [
          "SSH_AUTH_SOCK=%t/ssh-agent"
          "NO_COLOR=1"
        ];
        Restart = "always";
        RestartSec = 10;
      }
      // service;

      Install.WantedBy = [ "default.target" ];
    };
in
{
  home.packages = [
    llm-agents.codex
    codex-pair
  ];

  systemd.user.services.claude-rc = mkBridge {
    description = "Claude Code Remote Control bridge";
    command = "${lib.getExe llm-agents.claude-code} rc --spawn=worktree";
  };

  systemd.user.services.codex-rc = mkBridge {
    description = "Codex Remote Control bridge";
    command = "${lib.getExe llm-agents.codex} remote-control";
    unit = {
      StartLimitIntervalSec = 300;
      StartLimitBurst = 5;
    };
    service.KillSignal = "SIGINT";
  };
}
