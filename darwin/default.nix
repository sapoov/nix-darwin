{
  computerName,
  hostPlatform,
  self,
  ...
}:
let
  username = "sally";
in
{
  imports = [
    ./dock.nix
    ./homebrew.nix
    ./keyboard.nix
    ./trackpad.nix
    ./windows.nix
  ];

  nixpkgs.hostPlatform = hostPlatform;

  networking = {
    inherit computerName;
    localHostName = computerName;
  };

  system = {
    primaryUser = username;
    configurationRevision = self.rev or self.dirtyRev or null;

    # Compatibility baseline from the initial nix-darwin installation.
    stateVersion = 6;
  };

  # Determinate Nix manages the Nix installation.
  nix.enable = false;

  users.users.${username}.home = "/Users/${username}";

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "before-home-manager";
    users.${username} = import ../home;
  };
}
