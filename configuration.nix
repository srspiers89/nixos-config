{ config, lib, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  #fileSystems."/mnt/Backup" = {
  #  device = "/dev/disk/by-uuid/d9e28b71-7281-4603-bf4e-dc54735284a9";
  #  fsType = "btrfs";
  #  options = [
  #    "users"
  #    "nofail"
  #    ];
  #};

  networking.hostName = "nixos"; # Define your hostname.

  networking.networkmanager.enable = true;

  #networking.wireless = {
  #  enable = true;
  #  networks."ATT4dRW7NJ".psk = "7qi%wa#9vau9";
  #  extraConfig = "ctrl_interface=DIR=/var/run/wpa_supplicant GROUP=wheel";
  #};


  time.timeZone = "America/Chicago";

  hardware.graphics.enable = true;
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia.open = true;
  hardware.nvidia.modesetting.enable = true; # For wayland

  services.xserver.enable = true;
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
  };
  services.desktopManager.plasma6.enable = true;

  services.printing.enable = true;

  services.flatpak.enable = true;

  users.users.steven = {
    isNormalUser = true;
    extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.
    packages = with pkgs; [
      tree
    ];
  };

  programs.firefox.enable = true;

  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
    localNetworkGameTransfers.openFirewall = true;
  };

  # programs.mango.enable = true;

  #  programs.dms-shell = {
  #    enable = true;
      # systemd.enable = true;
  #  };

  environment.systemPackages = with pkgs; [
    vim
    wget
    alacritty
    git
    wineWow64Packages.waylandFull
    winetricks
    wmenu
    wl-clipboard
    wl-clip-persist
    cliphist
    xclip
    grim
    slurp
    swaybg
    #kdePackages.kate
    #kdePackages.dolphin
    pcmanfm
    steam-run
    btrfs-progs
  ];
  
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  nix.settings.experimental-features = [ "nix-command" "flakes"];

  nixpkgs.config.allowUnfree = true;

  system.stateVersion = "25.11"; # Did you read the comment?

}

