# Сервис обнаружения устройств в сети.
# ---
# Получить список устройств:
#   avahi-browse -art
{
  flake.modules.nixos.base = {

    services.avahi = {
      enable = true;
      nssmdns4 = true;
    };
  };
}
