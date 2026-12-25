# Сервис TuneD для тонкой настройки системы через профили.
# https://tuned-project.org/
#   tuned-adm active
#   tuned-adm list
{
  flake.modules.nixos.base =
    { config, lib, pkgs, ...}:
    {
      # Для доступности утилиты powerprofilesctl
      environment.systemPackages = [
        pkgs.power-profiles-daemon
      ];

      services.tuned = {
        enable = true;
        # Включить поддержку API power-profiles-daemon (PPD).
        # Включается в том числе сервис UPower
        ppdSupport = true;
        # Сопоставить профили PPD с профилями TuneD:
        #   ppd-profile = "tuned-profile" (tuned-adm list)
        ppdSettings.profiles = {
          balanced = "desktop";  # по умолчанию "balanced"
          performance = "throughput-performance";
          power-saver = "powersave";
        };
      };
    };
}
