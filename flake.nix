{
  description = "Multi-host NixOS for multiple machines";
    
    inputs = {
    	nixpkgs.url = "https://channels.nixos.org/nixos-26.11/nixexprs.tar.zst";
      nixpkgs-unstable.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";

      mangowm = {
        url = "github:mangowm/mango";
        inputs.nixpkgs.follows = "nixpkgs-unstable";
      };
      
      nur = {
        url = "github:nix-community/NUR";
        inputs.nixpkgs.follows = "nixpkgs-unstable";
      };

      waybar = {
        url = "github:Alexays/Waybar";
        inputs.nixpkgs.follows = "nixpkgs-unstable";
      };

      multiverse = {
        url = "github:fzakaria/nixpkgs-multiverse";
        inputs.nixpkgs.follows = "nixpkgs-unstable";
      };

      noctalia = {
        url = "github:noctalia-dev/noctalia";
        inputs.nixpkgs.follows = "nixpkgs-unstable";
      };

      noctalia-greeter = {
        url = "github:noctalia-dev/noctalia-greeter";
        inputs.nixpkgs.follows = "nixpkgs-unstable";
      };

	    home-manager = {
	      url = "github:nix-community/home-manager/release-26.11";
	      inputs.nixpkgs.follows = "nixpkgs";
	    };

      comin = {
        url = "github:nlewo/comin";
        inputs.nixpkgs.follows = "nixpkgs";
      };

      #hjem = {
      #  url = "github:feel-co/hjem";
      #  inputs.nixpkgs.follows = "nixpkgs-unstable";
      #};

    };
  
    outputs = inputs@{ self, nixpkgs, home-manager, comin, ... }:
      let
        mkMachine = hostname: nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          specialArgs = {inherit inputs hostname; };
          modules = [
            ./machines/${hostname}
            home-manager.nixosModules.home-manager
            comin.nixosModules.comin
            ({
              services.comin = {
                enable = true;
                remotes = [{
                  name = "origin";
                  url = "https://github.com/trevorhoner/nixos-dotfiles.git";
                  branches.main.name = "main";
                }];
              };
            })
            #inputs.hjem.nixosModules.default
            { networking.hostName = hostname; }
          ];
        };
      in 
      {
	      nixosConfigurations ={
          battlestation = mkMachine "battlestation";
          thinkpad      = mkMachine "thinkpad";
       };
      };
}
