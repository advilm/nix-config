_: {
  flake.modules.homeManager.spotify = {pkgs, ...}: {
    home.packages = [pkgs.nur.repos.nltch.spotify-adblock];
  };
}
