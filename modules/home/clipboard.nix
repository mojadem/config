{ pkgs, ... }:

let
  isDarwin = pkgs.stdenv.hostPlatform.isDarwin;
  copy = if isDarwin then "/usr/bin/pbcopy" else "${pkgs.wl-clipboard}/bin/wl-copy";
  paste = if isDarwin then "/usr/bin/pbpaste" else "${pkgs.wl-clipboard}/bin/wl-paste --no-newline";
in
{
  home.file.".local/bin/copy".source = pkgs.writeShellScript "copy" ''
    if [[ -n "$TMUX" ]]; then
      exec ${pkgs.tmux}/bin/tmux load-buffer -w -
    fi

    exec ${copy}
  '';

  home.file.".local/bin/paste".source = pkgs.writeShellScript "paste" ''
    exec ${paste}
  '';
}
