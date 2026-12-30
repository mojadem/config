{ inputs, username, ... }:

{
  networking.hostName = "spade";
  system.stateVersion = "25.11";

  imports = [
    inputs.home-manager.nixosModules.home-manager
    ./hardware-configuration.nix
    ../../modules/system
    ../../modules/nixos
    ../../modules/nixos/controller.nix
    ../../modules/nixos/kiosk.nix
  ];

  home-manager.users.${username} = ./home.nix;

  services.openssh.enable = true;
  users.users.${username}.openssh.authorizedKeys.keys = [
    "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIFkAG8iFsGAD2qjPiY7u25gA2ayAx/19pmu7BDLqnEOFAAAABHNzaDo= mojadem@yk1"
    "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIAaLSxR6xjX0xnluiCPt9gU5zw63U3gittsmCjotRnINAAAABHNzaDo= mojadem@yk2"
  ];
  services.avahi = {
    enable = true;
    settings.publish.disable-publishing = false;
    settings.publish.publish-addresses = true;
  };
}
