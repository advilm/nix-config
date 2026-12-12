_: {
  flake.modules.homeManager.yazi = {pkgs, ...}: {
    home.packages = [pkgs.ueberzugpp];
    programs.yazi = {
      enable = true;
      enableFishIntegration = true;
      shellWrapperName = "y";
    };
  };
}
