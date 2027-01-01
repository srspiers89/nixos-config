{ config, pkgs, ... }:

{
  uninstall = true;

  home.username = "steven";
  home.homeDirectory = "/home/steven";

  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "Steven";
        email = "misc962@proton.me";
      };
      init.defaultBranch = "main";
    };
  };

programs.waybar.enable = true;

#  wayland.windowManager.mango = {
#    enable = true;
#    settings = "";
#    autostart.sh = "";
#  };

#qt = {
#    enable = true;
#    platformTheme.name = "adwaita";
 #   style.name = "adwaita-dark";
 # };

  home.stateVersion = "25.11";
  programs.bash = {
    enable = true;
    shellAliases = {
      btw = "echo i use nixos, btw";
    };
  };

  home.packages = with pkgs; [
   lutris
   limo
   #vscode
   unar
   thunderbird
   vlc
   chromium
   #freetube
   #heroic
   powershell
   pince
   protontricks
   mangohud
  ];
}

#mango.hmModules.mango
