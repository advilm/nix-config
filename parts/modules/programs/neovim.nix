_: {
  flake.modules.homeManager.neovim = {customPackages, ...}: {
    home.packages = [customPackages.neovim];
    home.sessionVariables.EDITOR = "nvim";
  };
}
