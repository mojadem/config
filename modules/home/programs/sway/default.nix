{
  imports = [
    ../fuzzel.nix
    ../mako.nix
    ../slstatus
  ];

  xdg.configFile."sway".source = ./config;
}
