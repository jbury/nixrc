{ config, lib, pkgs, ... }:

let
	inherit (lib) mkIf;

	cfg = config.jbury.nixrc.home.modules.desktop.wayland.sway;
in {
	config = mkIf cfg.enable {
		wayland.windowManager.sway = let
			super = "Mod4";
			alt = "Mod1";
			control = "Ctrl";
			shift = "Shift";
			hyper = "${control}+${alt}+${super}+${shift}";
			meh = "${control}+${alt}+${shift}";
			left = "h";
			down = "j";
			up = "k";
			right = "l";

			# super+1..0 switches to workspace 1..10, super+shift+1..0 moves the focused window there.
			workspaceKeys = lib.listToAttrs (lib.concatMap (n: let
				key = toString (lib.mod n 10); # workspace 10 lives on the 0 key
			in [
				{ name = "${super}+${key}";          value = "workspace number ${toString n}"; }
				{ name = "${super}+${shift}+${key}"; value = "move container to workspace number ${toString n}"; }
			]) (lib.range 1 10));
		in {
			config = {
				modifier = "Mod4";
				keybindings = workspaceKeys // {
					# h/j/k/l are mostly taken by app launchers, so focus lives on the arrows.
					"${super}+Left"  = "focus left";
					"${super}+Down"  = "focus down";
					"${super}+Up"    = "focus up";
					"${super}+Right" = "focus right";

					"${super}+${shift}+e" = "exec swaynag -t warning -m 'Exit sway?' -B 'Yes' 'swaymsg exit'";

					"${super}+Return" = "exec ${pkgs.foot}/bin/foot";
					"Print" = "exec grimshot copy anything";
					"${super}+Print" = "exec grimshot savecopy anything screenshot.png";

					"${super}+l" = "exec swaylock -Fe -c000000";
					"${super}+f" = "exec firefox";
					"${super}+k" = "exec keepassxc";
					"${super}+s" = "exec ${pkgs.signal-desktop}/bin/signal-desktop --enable-features=UseOzonePlatform --ozone-platform=wayland";
					"${super}+m" = "exec spotify";

					"${super}+q" = "kill";
					#"${super}+space" = "exec $DOTFILES/bin/rofi/appmenu";
					#"${super}+Tab" = "exec $DOTFILES/bin/rofi/windowmenu";
					"${super}+Shift+c" = "reload";
					"${super}+${control}+${shift}+Escape" = "reload";
					#"${super}+question" = "exec $DOTFILES/bin/remontoire-toggle";
					"${super}+e" = "exec emacsclient -c";
					#"${super}+t" =
					#  "exec emacsclient -n -c ~/Documents/org-mode/todo.org && $DOTFILES/bin/activate emacs";
					#"${super}+n" =
					#  "exec emacsclient -n -c ~/Documents/org-mode/notes.org && $DOTFILES/bin/activate emacs";
					#"${super}+d" =
					#  "exec emacsclient -n -c -e '(org-roam-dailies-goto-today)' && $DOTFILES/bin/activate emacs";
					"${super}+${control}+t" =
						"exec $XDG_CONFIG_HOME/emacs/bin/org-capture -k t";
					"${super}+${control}+n" =
						"exec $XDG_CONFIG_HOME/emacs/bin/org-capture -k n";

					"${super}+${shift}+${left}" = "move left";
					"${super}+${shift}+${down}" = "move down";
					"${super}+${shift}+${up}" = "move up";
					"${super}+${shift}+${right}" = "move right";

					"${super}+${shift}+${control}+${left}" = "move output left";
					"${super}+${shift}+${control}+${down}" = "move output down";
					"${super}+${shift}+${control}+${up}" = "move output up";
					"${super}+${shift}+${control}+${right}" = "move output right";

					"${meh}+${left}" = "move workspace to output left";
					"${meh}+${down}" = "move workspace to output down";
					"${meh}+${up}" = "move workspace to output up";
					"${meh}+${right}" = "move workspace to output right";

					"${super}+${alt}+f" = "floating toggle";
					"${super}+${control}+f" = "fullscreen";
					"${super}+a" = "focus parent";
					"${super}+minus" = "scratchpad show";
					"${super}+${shift}+minus" = "move scratchpad";

					"XF86AudioRaiseVolume" =
						"exec pamixer -ui 2 && pamixer --get-volume > $SWAYSOCK.wob";
					"XF86AudioLowerVolume" =
						"exec pamixer -ud 2 && pamixer --get-volume > $SWAYSOCK.wob";
					"XF86AudioMute" =
						"exec pamixer -t && if [ $(pamixer --get-mute) == true ]; then; echo 0; else; pamixer --get-volume; fi > $SWAYSOCK.wob";

					"${super}+r" = ''mode "resize"'';
				};
				modes = {
					resize = {
						"${left}" = "resize shrink width 10px";
						"${down}" = "resize grow height 10px";
						"${up}" = "resize shrink height 10px";
						"${right}" = "resize grow width 10px";

						"Left" = "resize shrink width 10px";
						"Down" = "resize grow height 10px";
						"Up" = "resize shrink height 10px";
						"Right" = "resize grow width 10px";

						"Return" = ''mode "default"'';
						"Escape" = ''mode "default"'';
					};
				};
			};
		};
	};
}
