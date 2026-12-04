{ ... }: {
	imports = [
		./claude.nix
	];

	config.jbury.nixrc.home.modules.dev.ai = {
		claude.enable = true;
	};
}
