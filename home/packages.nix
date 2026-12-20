{ pkgs, ... }:
{
  home.packages = with pkgs; [
    fzf
    jdk27
    jq
    skhd
    tmux
    vim
    zoxide
  ];
}
