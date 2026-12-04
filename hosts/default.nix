# Shared by every host, NixOS and nix-darwin alike.  Only set options that exist on both
# here; NixOS-only config lives in ./nixos.nix, Darwin-only in templates/DarwinHost.nix.
{ lib, jbury-lib, config, pkgs, ... }:

let
	inherit (lib.types) str;
	inherit (jbury-lib) mkBoolOptDef mkOptDef mkOpt;

	cfg = config.jbury.nixrc.hostSettings;
in {
	# Top-level config options that dictate most per-host defaults
	options.jbury.nixrc.hostSettings = {
		userName   = mkOptDef str "jbury";
		# Override `email` on work machines; personalEmail stays the same everywhere.
		personalEmail = mkOptDef str "2317537+jbury@users.noreply.github.com";
		email      = mkOptDef str cfg.personalEmail;
		# Required; also sets networking.hostName (see below).
		hostname   = mkOpt str;
		hasDesktop = mkBoolOptDef false;

		# Single set point for both system.stateVersion and home-manager.stateVersion
		# (nix-darwin's system.stateVersion is a separate integer; see DarwinHost.nix).
		stateVersion     = mkOpt str;
		homeStateVersion = mkOptDef str cfg.stateVersion;

		timeZone = mkOptDef str "America/Los_Angeles";

		# Where this repo is checked out; used by the rebuild/update shell aliases.
		nixrcDir = mkOptDef str "/nixrc";
	};

	config = {
		networking.hostName = cfg.hostname;

		nix.settings = {
			download-buffer-size     = 524288000; # 500 MiB
			experimental-features    = ["nix-command" "flakes"];
			use-xdg-base-directories = true;
			trusted-users            = [ "root" ] ++ (if pkgs.stdenv.hostPlatform.isDarwin then [ "@admin" ] else [ "@wheel" ]);
		};

		# Packages for _every_ user to have access to - e.g. root, or steam, or whatever
		environment.systemPackages = with pkgs; [
			cacert
			curl
			envsubst
			git
			gnumake
			gnupg
			gum
			jq
			lsof
			openssl
			ripgrep
			tldr
			tree
			unzip
			vim
			wget
			yq-go
		];

		time.timeZone = cfg.timeZone;
	};
}
