{ pkgs, ... }:
let
  flake-compat = fetchTarball
    "https://github.com/edolstra/flake-compat/archive/master.tar.gz";
  eacnix = (import flake-compat {
    src = fetchTarball
      "https://github.com/samos667/eacnix/archive/f9b97b448fa2e8cb806f3ba542bdb75addc94dcb.tar.gz";
  }).defaultNix;
in
{
  imports = [ eacnix.nixosModules.default ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  eacnix.enable = true;
  eacnix.boot.addToBootOrder = true;

  # Workaround for a reported eacnix bug (issue #6)
  specialisation.eac.configuration.boot.kernelParams =
    [ "sysctl.kernel.kexec_load_disabled=1" ];

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  environment.systemPackages = [ pkgs.heroic ];

  # For Epic's anti-cheat service
  programs.nix-ld.enable = true;
  systemd.tmpfiles.rules = [
    "d /usr/local/bin 0755 root root -"
    "d /usr/lib/systemd/system 0755 root root -"
    "d /usr/lib/systemd/system/sockets.target.d 0755 root root -"
  ];
}