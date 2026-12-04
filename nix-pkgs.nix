{ inputs, lib, ... }:
{
	nixpkgs = {
		config.allowUnfreePredicate = pkg:
			builtins.elem (lib.getName pkg) [
				"claude-code"
				"discord"
				"discord-unwrapped"
				"slack"
				"spotify"
				"terraform"
			];

		overlays = [
			inputs.emacs-overlay.overlay
		];
	};
}
