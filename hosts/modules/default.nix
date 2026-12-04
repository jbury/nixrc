{ ... }: {
	imports = [
		./desktop.nix
		./docker.nix
		./hardening.nix
		./managedBoot.nix
		./managedNetwork.nix
		./managedUsers.nix
		./shell
		./sshd.nix
	];
}
