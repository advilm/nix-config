_: {
  flake.modules.nixos.zerotier = {pkgs, ...}: {
    environment.systemPackages = [pkgs.zerotierone];
  };
}
