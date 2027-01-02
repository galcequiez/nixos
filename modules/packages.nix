{ pkgs, ... }:

{
  programs.firefox.enable = true;

  environment.systemPackages = with pkgs; [
    kitty
    wget
    neovim
    fastfetch
    btop
    git
    spotify
    teams-for-linux
    vscode
    docker-compose
    dbeaver-bin
    claude-code
    onlyoffice-desktopeditors
    lenovo-legion
  ];
}
