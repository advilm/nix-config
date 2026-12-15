_: {
  flake.modules.nixos.tlp = {config, lib, ...}: let
    cfg = config.advil.tlp;
  in {
    options.advil.tlp.governor_on_ac = lib.mkOption {
      type = lib.types.str;
      default = "performance";
      description = "CPU scaling governor on AC power.";
    };

    options.advil.tlp.energy_performance_on_ac = lib.mkOption {
      type = lib.types.str;
      default = "performance";
      description = "CPU energy performance policy on AC power.";
    };

    config.services.tlp = {
      enable = true;
      settings = {
        CPU_SCALING_GOVERNOR_ON_AC = cfg.governor_on_ac;
        CPU_SCALING_GOVERNOR_ON_BAT = "powersave";

        CPU_ENERGY_PERF_POLICY_ON_AC = cfg.energy_performance_on_ac;
        CPU_ENERGY_PERF_POLICY_ON_BAT = "power";

        CPU_MIN_PERF_ON_AC = 0;
        CPU_MAX_PERF_ON_AC = 100;
        CPU_MIN_PERF_ON_BAT = 0;
        CPU_MAX_PERF_ON_BAT = 50;

        STOP_CHARGE_THRESH_BAT1 = 80;
      };
    };
  };
}
