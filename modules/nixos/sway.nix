{ pkgs, ... }:

{
  programs.sway = {
    enable = true;
    extraPackages = with pkgs; [
      cliphist
      grim
      libnotify
      mako
      mpv
      slurp
      swayimg
      swaylock
      tesseract
      wf-recorder
      wl-clipboard
      wlsunset
    ];
  };
}
