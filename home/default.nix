{ lib, pkgs, ... }:
{
  imports = [
    ./packages.nix
    ./yabai.nix
  ];

  home.stateVersion = "27.05";

  home.file = {
    ".bashrc".source = ./dotfiles/bashrc;
    ".vimrc".source = ./dotfiles/vimrc;
    ".zprofile".source = ./dotfiles/zprofile;
    ".zshrc".source = ./dotfiles/zshrc;
  };

  xdg.configFile = {
    "alacritty/alacritty.toml".source = ./dotfiles/alacritty.toml;
    "skhd/skhdrc".source = pkgs.replaceVars ./dotfiles/skhdrc {
      alacrittyApp = "${pkgs.alacritty}/Applications/Alacritty.app";
      yabai = lib.getExe pkgs.yabai;
      jq = lib.getExe pkgs.jq;
    };
    "tmux/tmux.conf".source = ./dotfiles/tmux.conf;
  };
}
