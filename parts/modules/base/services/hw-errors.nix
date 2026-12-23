# Обработка ошибок оборудования.
{
  flake.modules.nixos.base = {

    # Демон сборки событий об ошибках оборудования (CPU, RAM, PCI).
    # https://github.com/mchehab/rasdaemon
    # Просмотр ошибок:
    #   ras-mc-ctl --summary
    #   ras-mc-ctl --errors
    hardware.rasdaemon.enable = true;

    # Демон отслеживания состояния дисков (HDD, SSD).
    # https://www.smartmontools.org/wiki/TocDoc
    # Просмотр ошибок:
    #   smartctl -a /dev/sda
    services.smartd = {
      enable = true;
      extraOptions = [ "--quit=nodev0" ];
      notifications.systembus-notify.enable = true;
    };
  };
}
