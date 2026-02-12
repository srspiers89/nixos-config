{
  description = "My first flake";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-25.11";
    home-manager = {
      url = "github:nix-community/home-manager/release-25.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    mango = {
      url = "github:DreamMaoMao/mangowc";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, mango, home-manager, ... }: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ./configuration.nix
        mango.nixosModules.mango
        {
          programs.mango.enable = true;
        }
        home-manager.nixosModules.home-manager
        {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            #users.steven = import ./home.nix;
            users.steven.imports =
              [
                (
                  { ... }:
                  {
                    wayland.windowManager.mango = {
                      enable = true;
                      settings = "";
                      autostart_sh = "";
                    };
                  }
                )
              ]
              ++ [
                mango.hmModules.mango
                ./home.nix
              ];
            backupFileExtension = "backup";
          };
        }
      ];
    };
  };
}
