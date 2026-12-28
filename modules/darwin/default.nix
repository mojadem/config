{ username, ... }:

{
  nixpkgs.hostPlatform = "aarch64-darwin";
  users.users.${username}.home = "/Users/${username}/";

  environment.systemPath = [ "/opt/homebrew/bin" ];

  system.primaryUser = username; # needed for homebrew
  homebrew = {
    enable = true;
    casks = [ "spotify" ];
    taps = [
      "schappim/ocr"
    ];
    brews = [
      "schappim/ocr/ocr"
    ];
  };
}
