{
  imports = [ ../../current-yk.nix ];

  programs.fish = {
    enable = true;
    shellInit = builtins.readFile ./config/config.fish;
  };

  xdg.configFile = {
    "fish/conf.d".source = ./config/conf.d;
    "fish/functions".source = ./config/functions;
  };
}
