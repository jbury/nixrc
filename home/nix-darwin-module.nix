## nix-darwin counterpart of nixos-module.nix; the shared wiring lives in common.nix.
{ inputs, ... }: {
	imports = [
		inputs.home-manager.darwinModules.home-manager
		inputs.stylix.darwinModules.stylix
		./common.nix
	];
}
