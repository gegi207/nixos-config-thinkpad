{ config, lib, pkgs, ... }:

{
  imports = [ 
    ./hardware-configuration.nix
    ./llama-search.nix
    ./fortnite.nix
    ./claude-desktop.nix
  ];

  # Boot postavke
  boot = {
    loader.systemd-boot.enable = true;
    loader.efi.canTouchEfiVariables = true;
    plymouth.enable = true;
    plymouth.theme = "bgrt";
    kernelParams = [
      "quiet"
      "splash"
      # Fixovi za freezeove
      "i915.enable_psr=0"      
      "i915.enable_dc=0"       
      "i915.enable_fbc=0"      
      "intel_idle.max_cstate=2"
    ];
    consoleLogLevel = 3;
  };

  hardware.enableRedistributableFirmware = true;
  hardware.cpu.intel.updateMicrocode = true;

  # Use latest kernel
  boot.kernelPackages = pkgs.linuxPackages_latest;

  # Hostname
  networking.hostName = "djuro-laptop-thinkpad";

  # Network postavke
  networking.networkmanager.enable = true;
  networking.firewall.allowedTCPPorts = [ 445 139 ];
  networking.firewall.allowedUDPPorts = [ 137 138 ];

  # Time zone
  time.timeZone = "Europe/Zagreb";

  # Servisi
  services = {
    usbmuxd.enable = true;
    fwupd.enable = true;
    journald.extraConfig = "SyncIntervalSec=10s";
    openssh.enable = true;
    printing.enable = true;
    input-remapper.enable = true;
    input-remapper.enableUdevRules = true;
    picom = {
      enable = true;
        backend = "glx";
        vSync = true;
        shadow = true;
        fade = true;
        fadeDelta = 3;
        fadeSteps = [ 0.03 0.03 ];
        settings = {
          corner-radius = 10;
          blur = {
            method = "dual_kawase";
            strength = 5;
          };
        };
    };
    pipewire = {
      enable = true;
      pulse.enable = true;
      alsa.enable = true;
    };
    samba = {
      enable = true;
      # SAMBA Postavke
      settings = {
        global = {
          workgroup = "WORKGROUP";
          "server string" = "Djurin Nixos server";
          "netbios name" = "NIXOS";
          "guest account" = "nobody";
        };
        public = {
          path = "/samba/public";
          browseable = true;  
          "read only" = false;
          "guest ok" = true;
          "force user" = "nobody";
          "force group" = "nogroup";
          "create mask" = "0777";
          "directory mask" = "0777";
          "force directory mode" = "0777";
          "force create mode" = "0777";
        };  
      };
    };
  };

  ## XFCE i SDDM config
  services.xserver = {
    enable = true;
    desktopManager = {
      xterm.enable = false;
      xfce.enable = true;
    };
  };
  services.displayManager.defaultSession = "xfce";
  services.displayManager.sddm.enable = true;

  # Dopustenje za propriatery programe
  nixpkgs.config.allowUnfree = true;

  # Graphics driveri
  hardware.graphics.enable = true;
  hardware.graphics.enable32Bit = true;

  # Bluetooth driveri
  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;
  services.blueman.enable = true;

  # Ovo kao treba da neke stvari rade
  nixpkgs.config.permittedInsecurePackages = [
    "openssl-1.1.1w"
  ];

  # POPIS SVIH PACKAGEOVA - OVO EDITIRAJ
  environment.systemPackages = with pkgs; [
    # Korisni programi
    vlc
    firefox
    spotify
    guvcview
    obs-studio
    proton-vpn
    qbittorrent
    nicotine-plus
    kdePackages.kdenlive
    kdePackages.dolphin
    galculator
    rnote
    geogebra

    # Office programi
    thunderbird
    libreoffice-qt

    # Programi za programiranje
    jetbrains.pycharm
    jetbrains.idea
    jetbrains.clion
    vscode
    git
    sublime4
    gcc
    gdb
    gnumake
    jdk25

    # Gaming
    steam
    prismlauncher
    lutris
    heroic

    # Texting
    viber
    discord

    # Misc programi
    fastfetch
    htop
    wine
    winetricks
    vulkan-tools
    mesa-demos
    gnome-network-displays
    samba
    lsof
    libimobiledevice
    ifuse
    xfce4-battery-plugin
    parted
    geany

    # XFCE themeovi
    arc-theme
    papirus-icon-theme
    bibata-cursors
    rofi
    xfce4-whiskermenu-plugin
    xfce4-docklike-plugin
  ];

  # Fontovi
  fonts.packages = with pkgs; [
    liberation_ttf_v2
    helvetica-neue-lt-std
    dejavu_fonts
    nerd-fonts.jetbrains-mono
    inter
  ];
  fonts.fontDir.enable = true;

  # Neki sistemski programi
  programs.zsh.enable = true;
  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      stdenv.cc.cc.lib
      zlib
      openssl
    ];
  };

  # VirtualBox
  virtualisation.virtualbox.host.enable = true;
  virtualisation.virtualbox.host.enableExtensionPack = true;
  users.extraGroups.vboxusers.members = [ "gregor" ];

  # Autodelete za stare generacije
  nix.gc = {
    automatic = true;
    dates = "daily";
    options = "--delete-older-than 5d";
  };

  security.rtkit.enable = true;

  # Touchpad support
  services.libinput.enable = true;

  # User account
  users.users.gregor = {
    isNormalUser = true;
    shell = pkgs.zsh;
    extraGroups = [ "wheel" "networkmanager" ];
    packages = with pkgs; [
      tree
    ];
  };

  # NE DIRAJ
  system.stateVersion = "26.05";
}
