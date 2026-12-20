# Демон сборки событий об ошибках оборудования.
# https://github.com/mchehab/rasdaemon
#   ras-mc-ctl --summary
#   ras-mc-ctl --errors
{
  flake.modules.nixos.base = {

    hardware.rasdaemon.enable = true;
  };
}
