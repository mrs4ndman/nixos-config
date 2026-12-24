{
  description = "My NixOS laptop config";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nvim-conf.url = "github:mrs4ndman/nvim-conf";
    rose-pine-tmux = {
      url = "path:/home/mrsandman/Gitchub/tmux";
      flake = false;
    };
  };

  outputs = inputs@{ nixpkgs, home-manager, ...}: {
    nixosConfigurations.mixed-endian = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      specialArgs = {
        inherit inputs;
      };

      modules = [
        ./configuration.nix
	home-manager.nixosModules.default

	{
	  home-manager.useGlobalPkgs = true;
	  home-manager.useUserPackages = true;
	  home-manager.extraSpecialArgs = { inherit inputs; };
	  home-manager.users.mrsandman = import ./home/mrsandman.nix;

	}
      ];
    };
  };
}
