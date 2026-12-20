{ config, lib, pkgs, ... }:
{
  home.packages = [ pkgs.aerospace ];
  xdg.configFile."aerospace/aerospace.toml".source = ./dotfiles/aerospace.toml;

  launchd.agents.aerospace = {
    enable = true;
    domain = "gui";
    restartTriggers = [ config.xdg.configFile."aerospace/aerospace.toml".source ];
    config = {
      Label = "org.nixos.aerospace";
      ProgramArguments = [ (lib.getExe pkgs.aerospace) ];
      EnvironmentVariables.PATH = "${lib.makeBinPath [ pkgs.aerospace ]}:/usr/bin:/bin:/usr/sbin:/sbin";
      ProcessType = "Interactive";
      RunAtLoad = true;
      KeepAlive.SuccessfulExit = false;
    };
  };
}
