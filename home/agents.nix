{ inputs, pkgs, ... }:
let
  llm-agents = inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system};
in
{
  home.packages = [ llm-agents.claude-code ];

  programs.pi-coding-agent = {
    enable = true;
    package = llm-agents.pi;
    mutableSettings = true;
  };
}
