_: {
  flake.modules.homeManager.theme = {lib, ...}: {
    key = "advil.homeManager.theme";
    options.advil.theme.accentColor = lib.mkOption {
      type = lib.types.strMatching "#[0-9a-fA-F]{6}";
      default = "#82AAFF";
      description = "Desktop accent color in hexadecimal RGB notation.";
    };
  };
}
