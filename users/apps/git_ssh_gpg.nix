{ inputs, pkgs, ... }:

{
  programs.git = {
    enable = true;

    settings = {
      user = {
        name = "Romana";
        email = "science.zip@protonmail.com";
      };
    };

    signing = {
      key = "E7352B82889A8E06";
      format = "openpgp";
      signByDefault = true;
    };
  };

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings = {
      "github.com" = {
        User = "git";
        IdentitiesOnly = "yes";
        IdentityFile = inputs.secrets.ssh.github;
      };
      "*" = {
        addKeysToAgent = "confirm 1h";
      };
    };
  };

  programs.gpg = {
    enable = true;
    settings = {
      default-key = "BB784EE1325C2D5A";
    };
  };
  services.gpg-agent = {
    enable = true;
    enableSshSupport = true;
    pinentry.package = pkgs.pinentry-qt;
  };

}
