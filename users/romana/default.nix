{
  users.users.romana = {
    isNormalUser = true;
    description = "Romana";
    extraGroups = [
      "networkmanager"
      "wheel"
      "scanner"
      "lp"
      "libvirtd"
      "kvm"
      "cdrom"
    ];
  };

  home-manager.users.romana = ./home.nix;
}
