{ ... }:

{
	### Disks n' such
	# Filesystems mount by label; the LUKS container (boot-configuration.nix) is by-uuid.
	fileSystems = {
		"/" = {
			device = "/dev/disk/by-label/nixos";
			fsType = "ext4";
		};

		"/boot" = {
			device = "/dev/disk/by-label/boot";
			fsType = "vfat";
			options = [ "fmask=0022" "dmask=0022" ];
		};
	};

	swapDevices = [ ];
}
