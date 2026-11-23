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
  # https://nixos.org/manual/nixpkgs/unstable/#cuda-configuring-nixpkgs-for-cuda
  nixpkgs = {
    config = {
      cudaSupport = true;
      cudaForwardCompat = true;
      cudaCapabilities = [ "6.1" ]; # Find out with nvidia-smi --query-gpu=name,compute_cap
    };

    overlays = [
      (final: prev: {
        cudaPackages_12_9 = prev.cudaPackages_12_9.override (old: {
          manifests = old.manifests // {
            # https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/cuda-modules/packages/cudnn.nix#L125
            # nix eval .#nixosConfigurations.labin-703.pkgs._cuda.manifests.cudnn
            # cudnn 9.11.1 is the last to support cudaCapabilities from 5.0 to 7.4 (gtx 1070 has cudaCapabilities 6.1)
            cudnn = builtins.fromJSON (
              builtins.readFile (
                builtins.fetchurl {
                  url = "https://developer.download.nvidia.com/compute/cudnn/redist/redistrib_9.11.1.json";
                  sha256 = "sha256-rOgVg6N7j+I4MktzCH4y8pAJnL1tASdyufFOxO+sHyE=";
                }
              )
            );
          };
        });

        cudaPackages = final.lib.recurseIntoAttrs final.cudaPackages_12_9;
      })
    ];
  };

  nix.settings = {
    substituters = [ "https://cache.nixos-cuda.org" ];
    trusted-public-keys = [ "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M=" ];
  };

  # AMD (6500 xt)
  # services.xserver.videoDrivers = [ "amdgpu" ];
  # nixpkgs.config.rocmSupport = true;

}
