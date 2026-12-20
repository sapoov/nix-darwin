{
  config,
  lib,
  pkgs,
  ...
}:
{
  home.packages = [ pkgs.yabai ];
  xdg.configFile."yabai/yabairc".source = ./dotfiles/yabairc;

  launchd.agents.yabai = {
    enable = true;
    domain = "gui";
    restartTriggers = [ config.xdg.configFile."yabai/yabairc".source ];

    config = {
      # Reuse the label of the agent installed by yabai itself.
      Label = "com.asmvik.yabai";
      ProgramArguments = [ (lib.getExe pkgs.yabai) ];
      EnvironmentVariables.PATH = "${lib.makeBinPath [ pkgs.yabai ]}:/usr/bin:/bin:/usr/sbin:/sbin";
      ProcessType = "Interactive";
      RunAtLoad = true;
      KeepAlive.SuccessfulExit = false;
    };
  };

  home.activation.backupLegacyYabaiAgent = lib.hm.dag.entryBetween [ "setupLaunchAgents" ]
    [ "writeBoundary" ]
    ''
      yabaiAgent="$HOME/Library/LaunchAgents/com.asmvik.yabai.plist"
      yabaiBackup="$yabaiAgent.before-home-manager"
      if [[ -f "$yabaiAgent" && ! -e "$yabaiBackup" && ! -L "$yabaiBackup" ]] &&
        [[ "$(/usr/bin/plutil -extract ProgramArguments.0 raw -o - "$yabaiAgent" 2>/dev/null)" == "$HOME/.local/bin/yabai" ]]; then
        run /bin/cp -pn "$yabaiAgent" "$yabaiBackup"
      fi
    '';
}
