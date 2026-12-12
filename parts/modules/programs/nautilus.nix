_: {
  flake.modules.nixos.nautilus = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [nautilus file-roller];
    programs.nautilus-open-any-terminal = {
      enable = true;
      terminal = "alacritty";
    };
    services.gvfs.enable = true;
  };
}
