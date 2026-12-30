{ config, pkgs, ... }:

{
  imports = [ ./hardware-configuration.nix ];

  # Boot (UEFI)
  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 10;
  boot.loader.efi.canTouchEfiVariables = true;
  
# VM Settings
#  services.spice-vdagentd.enable = true;
#  services.qemuGuest.enable = true;


  # Sprache und Zeit
  time.timeZone = "Europe/Berlin";
  i18n.defaultLocale = "de_DE.UTF-8";
  console.keyMap = "de";
  services.xserver.xkb.layout = "de";

  # Netzwerk
  networking.hostName = "thinkpad";
  networking.networkmanager.enable = true;
  networking.networkmanager.plugins = [ pkgs.networkmanager-openvpn ];
  networking.firewall.enable = true;

  # Desktop: KDE Plasma
  services.displayManager.sddm.enable = true;
  services.displayManager.sddm.wayland.enable = true;
  services.desktopManager.plasma6.enable = true;

  # Firmware
  services.fwupd.enable = true;
  services.fstrim.enable = true;

  # Anwendungen
  programs.firefox.enable = true;
  programs.wireshark.enable = true;
  programs.wireshark.package = pkgs.wireshark;

  environment.systemPackages = with pkgs; [
    keepassxc
    putty
    openssh
    tio
    libreoffice-fresh
    hunspell
    hunspellDicts.de_DE
    hunspellDicts.en_US
    iperf3
    mtr
    nmap
    tcpdump
    ethtool
    dig
    wireguard-tools
    git
    vim
  ];

  # Benutzer
  users.users.admin = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
      "wireshark"
      "dialout"
    ];
  };

  # Cleanup
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 30d";
  };

  system.stateVersion = "26.11";
}