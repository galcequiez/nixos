{ pkgs, ... }:

{
  services = {
    desktopManager.plasma6.enable = true;

    displayManager.sddm = {
      enable = true;
      wayland.enable = true;
    };
  };

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  # Suite de correo, calendario y contactos (KMail, Kontact, Merkuro, Akonadi)
  programs.kde-pim.enable = false;
}
