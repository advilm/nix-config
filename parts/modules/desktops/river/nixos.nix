_: {
  flake.modules.nixos.river = _: {
    programs.river.enable = true;
    xdg.portal.wlr.enable = true;
    services.dbus.implementation = "broker";
  };
}
