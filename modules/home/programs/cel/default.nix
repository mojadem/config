{ inputs, pkgs, ... }:

{
  home.packages = [
    inputs.cel.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

  xdg.configFile."cel".source = ./config;
}
