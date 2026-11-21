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

  # Nvidia (1070ti)
  boot = {
    kernelParams = [ "NVreg_UsePageAttributeTable=1" ];
    blacklistedKernelModules = [ "nouveau" ];
  };
  services.xserver.videoDrivers = [ "nvidia" ];

  # AMD (6500 xt)
  # services.xserver.videoDrivers = [ "amdgpu" ];

}
