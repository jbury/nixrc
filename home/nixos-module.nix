## This is the nixos module that _wraps_ the home-manger configuration
## (which lives in home.nix).  Confusing?  Yeah, but I've not yet thought
## of a better way.  Maybe when I find a use for standalone home-manager?
## The shared wiring lives in common.nix; nix-darwin-module.nix is the Darwin twin.
{ inputs, ... }: {
	imports = [
		inputs.home-manager.nixosModules.home-manager
		inputs.stylix.nixosModules.stylix
		./common.nix
	];
}
