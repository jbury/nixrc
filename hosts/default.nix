{ inputs, lib, jbury-lib, config, pkgs, ... }:

let
	inherit (lib)       mkDefault;
	inherit (lib.types) str;
	inherit (jbury-lib) mkBoolOptDef mkOptDef mkOpt;

	cfg = config.jbury.nixrc.hostSettings;
in {
	imports = [
		./modules
	];

	# Top-level config options that dictate most per-host defaults
	options.jbury.nixrc.hostSettings = rec {
		userName   = mkOptDef str "jbury";
		# Override `email` on work machines; personalEmail stays the same everywhere.
		personalEmail = mkOptDef str "2317537+jbury@users.noreply.github.com";
		email      = mkOptDef str cfg.personalEmail;
		hostname   = mkOptDef str config.networking.hostname;
		hasDesktop = mkBoolOptDef false;

		# Single set point for both system.stateVersion and home-manager.stateVersion
		stateVersion     = mkOpt str;
		homeStateVersion = mkOptDef str stateVersion;

		timeZone = mkOptDef str "America/Los_Angeles";

		# Where this repo is checked out; used by the rebuild/update shell aliases.
		nixrcDir = mkOptDef str "/nixrc";
	};

	config = {
		nix = {
			settings = {
				auto-optimise-store      = true;
				download-buffer-size     = 524288000; # 500 MiB
				experimental-features    = ["nix-command" "flakes"];
				use-xdg-base-directories = true;
				trusted-users            = [ "root" ] ++ (if pkgs.stdenv.hostPlatform.isDarwin then [ "@admin" ] else [ "@wheel" ]);
			};

			gc = {
				automatic  = true;
				dates      = "weekly";
				persistent = true;
			};
		};

		# Packages for _every_ user to have access to - e.g. root, or steam, or whatever
		environment.systemPackages = with pkgs; [
			bind
			cacert
			cached-nix-shell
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
			xdg-user-dirs # Apparently some packages look for this specifically??
			yq-go
		];

		time.timeZone = cfg.timeZone;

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
