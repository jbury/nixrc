{ config, lib, ... }:

let
	inherit (lib) mkEnableOption mkIf;

	cfg = config.jbury.nixrc.hosts.modules.hardening;
in {
	options.jbury.nixrc.hosts.modules.hardening = {
		enable = mkEnableOption "baseline system hardening";
	};

	config = mkIf cfg.enable {
		# The Magic SysRq key is a key combo that lets users connected to the
		# system console of a Linux kernel to perform some low-level commands.
		boot.kernel.sysctl."kernel.sysrq" = 0;

		security = {
			# Kernel can't be replaced without a reboot.
			protectKernelImage = true;

			# wheel already gets full sudo from the NixOS default; this just makes shutdown passwordless.
			sudo.extraRules = [
				{
					groups = [ "wheel" ];
					commands = [{
						command = "/run/current-system/sw/bin/shutdown";
						options = [ "NOPASSWD" ];
					}];
				}
			];
		};
	};
}
