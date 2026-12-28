{
  imports = [
    ../fuzzel.nix
    ../slstatus
  ];

  xdg.configFile."sway".source = ./config;
}
