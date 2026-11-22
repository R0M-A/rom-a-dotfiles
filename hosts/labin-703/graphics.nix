{
  hardware = {
    graphics = {
      enable = true;
      enable32Bit = true;
    };

    # AMD (6500xt)
    # amdgpu = {
    #   initrd.enable = true;
    #   opencl.enable = true;
    #   zluda.enable = true;
    # };

    # Nvidia (1070ti)
    nvidia = {
      open = false; # 20 series and beyond
      modesetting.enable = true;
      branch = "legacy_580"; # 20 series and beyond
      nvidiaSettings = true;
    };
  };

  boot = {
    kernelParams = [ "NVreg_UsePageAttributeTable=1" ];
    blacklistedKernelModules = [ "nouveau" ];
  };
  services.xserver.videoDrivers = [ "nvidia" ];

  # https://wiki.nixos.org/wiki/CUDA#Enabling_CUDA_In_Packages
  # https://ryantm.github.io/nixpkgs/languages-frameworks/cuda/
  nixpkgs.config.cudaSupport = true;
  nix.settings = {
    substituters = [ "https://cache.nixos-cuda.org" ];
    trusted-public-keys = [ "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M=" ];
  };

  # AMD (6500 xt)
  # services.xserver.videoDrivers = [ "amdgpu" ];
  # nixpkgs.config.rocmSupport = true;

}
