{ config, lib, pkgs, ... }:

let
	inherit (lib) mkDefault mkEnableOption mkIf;

	cfg = config.jbury.nixrc.hosts.modules.managedBoot;
in {
	options.jbury.nixrc.hosts.modules.managedBoot = {
		enable = mkEnableOption "Nixos-managed boot";
	};

	config = mkIf cfg.enable {
		boot = {
			kernelPackages = pkgs.linuxPackages_latest;

			loader = {
				systemd-boot = {
					enable = mkDefault true;
					configurationLimit = 5;

					# Fix a security hole left around for backwards compatibility.  See
					# nixpkgs/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
					editor = false;
				};

				efi = {
					canTouchEfiVariables = true;
					efiSysMountPoint = "/boot";
				};
			};

			tmp = {
				# Mounting /tmp in RAM forces temp files to get cleaned on reboot
				useTmpfs = mkDefault true;
				# If we aren't using tmpfs, enable the purge-on-boot feature to
				# enforce volatility on /tmp
				cleanOnBoot = mkDefault (!config.boot.tmp.useTmpfs);
			};
		};
	};
}
