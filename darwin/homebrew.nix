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
      "orion"
      "skim"
      "tornikegomareli/tap/spacewalk"
      "visual-studio-code"
      "zotero"
      "lulu"
    ];
  };
}
