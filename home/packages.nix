{ pkgs, ... }:
{
  home.packages = with pkgs; [
    alacritty
    fzf
    jdk27
    jq
    tmux
    vim
    zoxide
    entr
  ];
}
