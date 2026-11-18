{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    gparted
    dosfstools # all the FAT fs
    ntfs3g # NTFS
  ];
}
