{pkgs, ...}: {
  home.packages = with pkgs; [
    wineWowPackages.stable
  ];

  home.stateVersion = "25.05";
}
