{
  description = "Nixos config flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    antigravity-nix = {
      url = "github:jacopone/antigravity-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    freebuff-nix = {
      url = "github:jawuku/freebuff-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

	qylock = {
		url = "github:Darkkal44/qylock";
		inputs.nixpkgs.follows = "nixpkgs";
	};
  };

  outputs = { self, nixpkgs, freebuff-nix, ... }@inputs:
    let
      system = "x86_64-linux";
    in {
      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };

        modules = [
          ./configuration.nix

          ({ pkgs, ... }: {
            environment.systemPackages = [
              freebuff-nix.packages.${pkgs.system}.default
            ];
          })
        ];
      };
    };
}

