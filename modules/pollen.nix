{ pkgs, pollen, ... }:
let
  packages = pollen.packages.${pkgs.stdenv.hostPlatform.system};
in
{
  # Caché binaria de Pollen (requiere el input sin nixpkgs "follows")
  nix.settings = {
    extra-substituters = [ "https://noctalia.cachix.org" ];
    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];
  };

  # Pantalla de login de Pollen (reemplaza a SDDM)
  imports = [ pollen.nixosModules.pollen-login ];
  services.displayManager.pollen-login = {
    enable = true;
  };

  programs.umbriel = {
    enable = true;
    package = packages.umbriel;
    portalPackage = packages.xdg-desktop-portal-umbriel;
  };

  environment.systemPackages = [
    packages.pollen-session
    packages.pollen-desktop
    packages.pollen-settings
    packages.pollen-greeter # Lock screen
    packages.luciole
    packages.pollen-calc
    pkgs.kitty
  ];

  services.displayManager.sessionPackages = [ packages.pollen-session ];
  systemd.packages = [ packages.pollen-session ];

  xdg.portal.configPackages = [ packages.pollen-session ];
  xdg.portal.extraPortals = [
    packages.pollen-desktop
    packages.luciole
  ];

  services.gvfs.enable = true; # Network folders and phones in Luciole
  services.udisks2.enable = true; # USB drives in Luciole
}
