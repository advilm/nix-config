_: {
  flake.modules.homeManager.gpu_screen_recorder = {pkgs, ...}: {
    home.packages = with pkgs; [
      gpu-screen-recorder
      gpu-screen-recorder-gtk
    ];
  };
}
