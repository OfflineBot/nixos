{
    flake.modules.nixos.host-pc = {
        boot.supportedFilesystems = [ "ntfs" ];

        fileSystems."/mnt/games" = {
            device = "/dev/disk/by-uuid/2382FA771D8A1458";
            fsType = "ntfs3";
            options = [ "uid=1000" "gid=100" "rw" "prealloc" "nofail" "x-systemd.automount" ];
        };
    };
}
