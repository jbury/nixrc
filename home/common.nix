## Platform-agnostic half of the home-manager wiring: turns hostSettings into homeSettings
## and hands my home.nix to home-manager.  Imported by nixos-module.nix and
## nix-darwin-module.nix, which add the platform's home-manager and stylix modules.
{ config, pkgs, ... }:
let
	hostSettings = config.jbury.nixrc.hostSettings;
	isDarwin     = pkgs.stdenv.hostPlatform.isDarwin;

	homeSettings = {
		inherit isDarwin;
		userName      = hostSettings.userName;
		homeDirectory = (if isDarwin then "/Users/" else "/home/") + hostSettings.userName;
		email         = hostSettings.email;
		personalEmail = hostSettings.personalEmail;
		hostname      = hostSettings.hostname;
		hasDesktop    = hostSettings.hasDesktop;
		stateVersion  = hostSettings.homeStateVersion;
		nixrcDir      = hostSettings.nixrcDir;
	};
in {
	imports = [
		./stylix.nix
	];

	config.home-manager = {
		useGlobalPkgs   = true;
		useUserPackages = true;

		users.${homeSettings.userName}.imports = [ ./home.nix ];
		extraSpecialArgs = { inherit homeSettings; };
	};
}
