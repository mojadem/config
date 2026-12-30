{ lib, ... }:

{
  imports = [ ../../modules/home ];

  programs.ssh.enable = lib.mkForce false;
}
