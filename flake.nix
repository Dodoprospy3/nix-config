{
	description = "Nixos config flake";

	inputs = {
		nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

		home-manager = {
			url = "github:nix-community/home-manager";
			inputs.nixpkgs.follows = "nixpkgs";
		};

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

		nvimrc = {
			url = "github:Dodoprospy3/nvimrc";
			flake = false;
		};

		hyprdots = {
			url = "github:Dodoprospy3/hyprdots";
			flake = false;
		};

		quickshell-config = {
			url = "github:Dodoprospy3/quickshell-config";
			flake = false;
		};

		tmux-conf = {
			url = "github:Dodoprospy3/tmux-conf";
			flake = false;
		};
	};

	outputs = { self, nixpkgs, antigravity-nix, freebuff-nix, ... }@inputs:
	let
		system = "x86_64-linux";
		pkgs = nixpkgs.legacyPackages.${system};
	in
	{
		nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
			specialArgs = {inherit inputs;};
			modules = [
				./configuration.nix
				inputs.home-manager.nixosModules.default
				({ pkgs, ... }: {
					environment.systemPackages = [
						freebuff-nix.packages.${pkgs.system}.default
					];
				})
			];
		};
	};
}

