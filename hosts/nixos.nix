# Shared by every NixOS host (bare metal and WSL).  Not imported by nix-darwin hosts.
{ lib, pkgs, ... }:

let
	inherit (lib) mkDefault;
in {
	imports = [
		./.
		./modules
	];

	config = {
		nix = {
			# Unsafe on Darwin (see nix.optimise there instead).
			settings.auto-optimise-store = true;

			gc = {
				automatic  = true;
				dates      = "weekly";
				persistent = true;
			};
		};

		environment.systemPackages = with pkgs; [
			bind
			cached-nix-shell
			xdg-user-dirs # Apparently some packages look for this specifically??
		];

		i18n = {
			defaultLocale = mkDefault "en_US.UTF-8";

			extraLocaleSettings = {
				LC_ADDRESS        = "en_US.UTF-8";
				LC_IDENTIFICATION = "en_US.UTF-8";
				LC_MEASUREMENT    = "en_US.UTF-8";
				LC_MONETARY       = "en_US.UTF-8";
				LC_NAME           = "en_US.UTF-8";
				LC_NUMERIC        = "en_US.UTF-8";
				LC_PAPER          = "en_US.UTF-8";
				LC_TELEPHONE      = "en_US.UTF-8";
				LC_TIME           = "en_US.UTF-8";
			};
		};
	};
}
