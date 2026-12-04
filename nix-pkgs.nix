{ inputs, lib, ... }:
{
	nixpkgs = {
		config.allowUnfreePredicate = pkg:
			builtins.elem (lib.getName pkg) [
				"aspell-dict-en-science"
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
