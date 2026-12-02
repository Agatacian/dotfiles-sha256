# OpenCode instructions, agent settings and skills, applied as whichever user runs the activation
# (evaluate with --impure). Providers, MCP servers and the Git identity come from the
# machine, not from here.
{ pkgs, ... }:
{
  home = {
    username = builtins.getEnv "USER";
    homeDirectory = builtins.getEnv "HOME";
    stateVersion = "26.11";
  };

  # No user session needed: skip what Home Manager adds by default but nothing here uses.
  systemd.user.enable = false;
  programs.man.enable = false;
  xdg.mime.enable = false;
  manual.manpages.enable = false;
  i18n.glibcLocales = pkgs.glibcLocales.override {
    allLocales = false;
    locales = [ "en_US.UTF-8/UTF-8" ];
  };
  news.display = "silent";

  home.file.".agents/skills" = {
    source = ../agents/skills;
    recursive = true;
    force = true;
  };

  xdg.configFile."opencode/AGENTS.md" = {
    source = ../agents/AGENTS.md;
    force = true;
  };
  # Read over the machine's opencode.json (providers, MCP servers, default model).
  xdg.configFile."opencode/opencode.jsonc" = {
    source = ../opencode/opencode.jsonc;
    force = true;
  };
}
