{ pkgs, ... }:

{
  imports = [
    ./clipboard.nix
    ./passage.nix
    ./programs/cel
    ./programs/fish
    ./programs/git.nix
    ./programs/jj.nix
    ./programs/kak
    ./programs/pi
    ./programs/ssh.nix
    ./programs/tmux
  ];

  home.stateVersion = "25.11";
  programs.home-manager.enable = true;

  home.packages = with pkgs; [
    age
    aspell
    aspellDicts.en
    chafa
    diffr
    ffmpeg
    figlet
    fzf
    gh
    glow
    hyperfine
    jq
    just
    kakoune
    kakoune-lsp
    lazygit
    mdformat
    moreutils
    ncdu
    nixfmt
    par
    pi-coding-agent
    prettier
    rclone
    ripgrep
    rsync
    shfmt
    sl
    stylua
    tealdeer
    tmux
    tree
    typescript-language-server
    unzip
    wget
    yamlfmt
    yubikey-manager
  ];

  programs.bat = {
    enable = true;
    config.theme = "gruvbox-dark";
  };

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  programs.fd = {
    enable = true;
    ignores = [
      ".git/"
      "node_modules/"
    ];
  };

  xdg.enable = true;
}
