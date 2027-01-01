{ config, lib, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  fileSystems."/mnt/server_share" = {
    device = "192.168.1.248:/srv/nfs";
    fsType = "nfs";
    options = [ "x-systemd.automount" "noauto" ]; # Mounts on access, avoids boot hangs if server is offline
  };

  networking.hostName = "nixos"; # Define your hostname.

  networking.networkmanager.enable = true;

  # Disable NetworkManager's internal DNS resolution
  networking.networkmanager.dns = "none";

  # These options are unnecessary when managing DNS ourselves
  networking.useDHCP = false;
  networking.dhcpcd.enable = false;

  # Configure DNS servers manually (this example uses Cloudflare and Google DNS)
  # IPv6 DNS servers can be used here as well.
  networking.nameservers = [
    "1.1.1.1"
    "1.0.0.1"
  ];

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
  services.desktopManager.plasma6.enable = false;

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

  programs.mango.enable = true;
  programs.mango.addLoginEntry = true;

  programs.git = {
    enable = true;
    config = [{
      user = {
        name = "Steven";
        email = "misc962@proton.me";
      };
      init.defaultBranch = "main";
    }];
  };

  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
    localNetworkGameTransfers.openFirewall = true;
  };

  environment.systemPackages = with pkgs; [
    vim
    wget
    alacritty
    #git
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
    kdePackages.kate
    kdePackages.dolphin
    pcmanfm
    steam-run
    btrfs-progs
    #nix-update
    #dotnet-sdk_11
    #dotnet-runtime_11
    libreoffice
    qbittorrent
    #proton-vpn
    lutris
    limo
    unar
    chromium
    vlc
    mangohud
    waybar

    unstable.freetube
    unstable.proton-vpn
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  services.openssh.enable = true;
  services.openssh.allowSFTP = true;

  services.tailscale.enable = false;

  nix.settings.experimental-features = [ "nix-command" "flakes"];

  nixpkgs.config.allowUnfree = true;

  system.stateVersion = "25.11"; # Did you read the comment?

}

