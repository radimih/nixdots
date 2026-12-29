# Сервис, предоставляющий возможность обновлять прошивки оборудования.
# ---
# https://fwupd.org/lvfs/docs/users
{
  flake.modules.nixos.base = {

    services.fwupd.enable = true;
  };
}
