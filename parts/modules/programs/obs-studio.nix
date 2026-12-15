_: {
  flake.modules.nixos.obs-studio = {config, lib, pkgs, ...}: let
    cfg = config.advil.obs-studio;
  in {
    options.advil.obs-studio.enablePlugins = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "Whether to install the OBS Studio plugin bundle.";
    };

    config.programs.obs-studio = {
      enable = true;
      enableVirtualCamera = true;
      plugins = lib.optionals cfg.enablePlugins (with pkgs.obs-studio-plugins; [
        droidcam-obs
        obs-backgroundremoval
        obs-vkcapture
      ]);
    };
  };
}
