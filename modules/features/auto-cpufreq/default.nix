{ ... }:
{
  flake.nixosModules.auto-cpufreq = { ... }: {
    services.auto-cpufreq = {
      enable = true;
      settings = {
        charger = {
          governer = "performance";
          turbo = "auto";
        };
        battery = {
          governer = "powersave";
          turbo = "auto";
        };
      };
    };
  };
}
