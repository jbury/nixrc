{ config, jbury-lib, ... }:

let
	inherit (jbury-lib) mkBoolOptDef;

	cfg          = config.jbury.nixrc.hosts.templates.nixosHost;
	hostSettings = config.jbury.nixrc.hostSettings;
in {
	imports = [
		../nixos.nix
	];

	options.jbury.nixrc.hosts.templates.nixosHost = {
		docker        = mkBoolOptDef true;
		hardening     = mkBoolOptDef true;
		manageNetwork = mkBoolOptDef true;
		manageBoot    = mkBoolOptDef true;
		manageUsers   = mkBoolOptDef true;
		sshd          = mkBoolOptDef false;
	};

	config = {
		jbury.nixrc.hosts.modules = {
			docker.enable         = cfg.docker;
			hardening.enable      = cfg.hardening;
			managedNetwork.enable = cfg.manageNetwork;
			managedBoot.enable    = cfg.manageBoot;
			managedUsers.enable   = cfg.manageUsers;
			sshd.enable           = cfg.sshd;
		};

		system.stateVersion = hostSettings.stateVersion;
	};
}
