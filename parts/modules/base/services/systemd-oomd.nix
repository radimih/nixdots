# ---
# https://www.freedesktop.org/software/systemd/man/latest/systemd-oomd.service.html
# ---
# Вывести какой-либо сервис из под:
#   systemd.services.<сервис>.serviceConfig.ManagedOOMPreference = "avoid";
# ---
# Посмотреть текущий статус службы:
#   oomctl
{
  flake.modules.nixos.base = {

    systemd.oomd = {
      enable = true;
      enableRootSlice = true;      # cgroup прямо под -.slice
      enableSystemSlice = true;    # системные сервисы, nix-daemon, контейнеры
      enableUserSlices = true;     # user@.slice и пользовательские cgroup

      # https://www.freedesktop.org/software/systemd/man/latest/oomd.conf.html#[OOM]%20Section%20Options
      settings.OOM = {
        # Порог давления на память для срабатывания, по умолчанию 60%
        DefaultMemoryPressureLimit = "60%";
        # Давление должно держаться столько времени, иначе ложные срабатывания
        DefaultMemoryPressureDurationSec = "20s";
        # При каком заполнении swap начинать действовать
        SwapUsedLimit = "90%";
      };
    };

    # https://www.man7.org/linux/man-pages/man5/user.service.5.html
    # https://www.man7.org/linux/man-pages/man7/systemd.special.7.html

    # Защита активной пользовательской сессии
    systemd.slices."user-" = {
      description = "Desktop session for any user";
      sliceConfig = {
        # Гарантированный минимум памяти — её не отберут другие юниты
        MemoryMin = "1G";
        # Мягкий резерв: вытесняется только при реальной нехватке
        MemoryLow = "2G";
        # Приоритет CPU и диска относительно фоновых задач
        CPUWeight = 200;
        IOWeight = 200;
        # Разрешить oomd убивать процессы внутри этой сессии при давлении
        ManagedOOMMemoryPressure = "kill";
        ManagedOOMMemoryPressureLimit = "60%";
      };
    };
  };
}
