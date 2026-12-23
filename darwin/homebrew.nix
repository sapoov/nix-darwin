{
  homebrew = {
    enable = true;

    onActivation = {
      autoUpdate = false;
      cleanup = "none";
      upgrade = false;
    };

    taps = [
      "tornikegomareli/tap"
    ];

    casks = [
      "font-jetbrains-mono-nerd-font"
      "skim"
      "search-browser"
      "visual-studio-code"
      "zotero"
      "lulu"
      "cloudflare-warp"
      "easy-move+resize"
    ];
  };
}
