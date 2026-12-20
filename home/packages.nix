{ pkgs, ... }:
{
  home.packages = with pkgs; [
    alacritty
    fzf
    jdk27
    jq
    skhd
    tmux
    vim
    zoxide
  ];
}
