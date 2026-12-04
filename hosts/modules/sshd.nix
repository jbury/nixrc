{ config, lib, jbury-lib, ... }:

let
	inherit (lib) mkEnableOption mkIf;
	inherit (lib.types) listOf str;
	inherit (jbury-lib) mkOptDef;

	cfg          = config.jbury.nixrc.hosts.modules.sshd;
	hostSettings = config.jbury.nixrc.hostSettings;
in {
	options.jbury.nixrc.hosts.modules.sshd = {
		enable = mkEnableOption "hardened OpenSSH server";

		# Public keys allowed to log in as hostSettings.userName.  Password auth is off, so an
		# empty list means nobody can get in over SSH.
		authorizedKeys = mkOptDef (listOf str) [];
	};

	config = mkIf cfg.enable {
		services.openssh = {
			enable          = true;
			startWhenNeeded = true;
			openFirewall    = true;

			settings = {
				PasswordAuthentication       = false;
				KbdInteractiveAuthentication = false;
				PermitRootLogin              = "no";
				AllowUsers                   = [ hostSettings.userName ];
				X11Forwarding                = false;
			};
		};

		users.users.${hostSettings.userName}.openssh.authorizedKeys.keys = cfg.authorizedKeys;
	};
}
