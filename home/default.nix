{ lib, pkgs, ... }:
{
  imports = [
    ./packages.nix
    ./aerospace.nix
  ];

  home.stateVersion = "27.05";

  home.file = {
    ".bashrc".source = ./dotfiles/bashrc;
    ".vimrc".source = ./dotfiles/vimrc;
    ".zprofile".source = ./dotfiles/zprofile;
  };

  programs.zsh = {
    enable = true;
    oh-my-zsh = {
      enable = true;
      theme = "alanpeabody";
      plugins = [ "git" "tmux" ];
    };

    initContent = lib.mkBefore ''
      export ZSH_TMUX_AUTOSTART="true"
      export MANPATH="/usr/local/man:$MANPATH"

      alias cls=clear
      alias cd=z
      alias skim='open -a Skim'

      export PATH=$PATH:/Users/sally/.local/bin
      export PATH=$PATH:/Users/sally/.local/scripts
      export PATH=$PATH:/Users/sally/.cargo/bin
      export AVENV=/Users/sally/Development/ares/AresVenv/bin/activate

      function sares() {
        source /Users/sally/Development/AresVenv/bin/activate
      }

      eval "$(zoxide init zsh)"
    '';
  };

  xdg.configFile = {
    "alacritty/alacritty.toml".source = ./dotfiles/alacritty.toml;
    "tmux/tmux.conf".source = ./dotfiles/tmux.conf;
  };
}
