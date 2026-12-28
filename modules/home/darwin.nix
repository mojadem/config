{ pkgs, ... }:

{
  imports = [ ./programs/aerospace.nix ];

  home.packages = with pkgs; [
    coreutils
    stats
  ];
}
