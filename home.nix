{ config, pkgs, ... }:

{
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
   vscode
   unar
   thunderbird
   vlc
   chromium
   freetube
   #heroic
   powershell
   pince
   protontricks
   pcloud
  ];
}

#mango.hmModules.mango
