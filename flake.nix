{
	description =
	"A gross nixos-wsl config. Approximately none incandescence to be found";

	inputs = {
		nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

		nixpkgs-wayland = {
			url = "github:nix-community/nixpkgs-wayland";

			#TODO: Supposedly this isn't needed to prevent an extra nixpkgs eval?
			# inputs.nixpkgs.follows = "nixpkgs";
		};

		nixos-hardware.url = "github:nixos/nixos-hardware";

		nix-darwin = {
			url = "github:nix-darwin/nix-darwin/master";

			inputs.nixpkgs.follows = "nixpkgs";
		};

		nixos-wsl = {
			url = "github:nix-community/NixOS-WSL/main";

			inputs.nixpkgs.follows = "nixpkgs";
		};

		home-manager = {
			url = "github:nix-community/home-manager/master";

			inputs.nixpkgs.follows = "nixpkgs";
		};

		emacs-overlay = {
			url = "github:nix-community/emacs-overlay";

			inputs.nixpkgs.follows = "nixpkgs";
		};

		stylix = {
			url = "github:nix-community/stylix";

			inputs.nixpkgs.follows = "nixpkgs";
		};

	};

	outputs = inputs@{ self, nixpkgs, nixpkgs-wayland, nixos-wsl, nix-darwin, home-manager, emacs-overlay, stylix, ... }:
	let
		lib = nixpkgs.lib;

		jbury-lib = import ./lib {
			inherit lib;
		};
	in {
		nixosConfigurations = {
			gwyn = nixpkgs.lib.nixosSystem {
				specialArgs = { inherit jbury-lib inputs; };
				modules = [
					./nix-pkgs.nix
					./hosts/profiles/gwyn
					./home/nixos-module.nix
				];
			};
			lautrec = nixpkgs.lib.nixosSystem {
				specialArgs = { inherit jbury-lib inputs; };
				modules = [
					./nix-pkgs.nix
					./hosts/profiles/lautrec
					./home/nixos-module.nix
				];
			};
		};

		darwinConfigurations = {
			seath = nix-darwin.lib.darwinSystem {
				specialArgs = { inherit jbury-lib inputs; };
				modules = [
					./nix-pkgs.nix
					./hosts/profiles/seath
					./home/nix-darwin-module.nix
				];
			};
		};

		# `nix flake check` builds each host's system closure.  Only the current platform's
		# checks are built by default; `--all-systems` evaluates the rest too.
		checks = {
			x86_64-linux   = lib.mapAttrs (_: host: host.config.system.build.toplevel) self.nixosConfigurations;
			aarch64-darwin = lib.mapAttrs (_: host: host.system) self.darwinConfigurations;
		};
	};
}
