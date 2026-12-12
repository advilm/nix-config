_: {
  flake.modules.homeManager.overskride = {pkgs, ...}: {
    home.packages = [pkgs.overskride];
  };
}
