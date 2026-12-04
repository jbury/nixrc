# Emacs for Doom.  Nix provides Emacs itself, a daemon for emacsclient, and the external
# tools Doom expects; Doom and my private config are cloned by hand:
#
#   git clone --depth 1 https://github.com/doomemacs/doomemacs ~/.config/emacs
#   git clone <my doom config repo> ~/.config/doom
#   doom install
#
# After that, `doom sync` manages Doom's packages (and `doom doctor` complains about anything
# missing from the list below).
{ config, lib, pkgs, homeSettings, ... }:

let
	inherit (lib) mkEnableOption mkIf;

	cfg = config.jbury.nixrc.home.modules.editors.emacs;

	# pgtk is the native Wayland build; on macOS the plain build is the native Cocoa one.
	emacsPackage = if homeSettings.isDarwin then pkgs.emacs-unstable else pkgs.emacs-unstable-pgtk;
in {
	options.jbury.nixrc.home.modules.editors.emacs = {
		enable = mkEnableOption "emacs";
	};

	config = mkIf cfg.enable {
		programs.emacs = {
			enable  = true;
			package = emacsPackage;

			# Packages with native modules are much easier to build here than via `doom sync`.
			extraPackages = epkgs: [
				epkgs.vterm
			];
		};

		services.emacs = {
			enable = true;
			# Desktop entry for emacsclient on Linux.
			client.enable = true;
			# Linux: start the daemon on first emacsclient instead of at login.  (macOS uses a
			# launchd agent, which just starts it.)
			socketActivation.enable = !homeSettings.isDarwin;
		};

		# Doom's CLI (`doom sync`, `doom doctor`, and bin/org-capture for the sway binding).
		home.sessionPath = [ "${config.xdg.configHome}/emacs/bin" ];

		home.packages = [
			pkgs.editorconfig-core-c
			pkgs.fd
			pkgs.shellcheck
			# (en-computers and en-science have both been dropped from nixpkgs.)
			(pkgs.aspellWithDicts (dicts: [ dicts.en ]))
		];
	};
}
