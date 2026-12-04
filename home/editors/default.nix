{ ... }: {
	imports = [
		./emacs.nix
		./vim.nix
	];

	config.jbury.nixrc.home.modules.editors = {
		emacs.enable = true;
		vim.enable   = true;
	};
}
