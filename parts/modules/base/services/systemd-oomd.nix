# Настройка out-of-memory (OOM) killer.
# ---
# TODO: systemd-oomd: более тонкая настройка
# ---
# Посмотреть текущий статус службы:
#   oomctl
{
  flake.modules.nixos.base = {

    systemd.oomd = {
      enable = true;
      # enableRootSlice = true;    # cgroup прямо под -.slice
      # enableSystemSlice = true;  # системные сервисы, nix-daemon, контейнеры
      enableUserSlices = true;     # user@.slice и пользовательские cgroup

      # https://www.freedesktop.org/software/systemd/man/latest/oomd.conf.html#[OOM]%20Section%20Options
      settings.OOM = {
        # Порог давления на память для срабатывания, по умолчанию 80%
        DefaultMemoryPressureLimit = "80%";
        # Давление должно держаться столько времени, иначе ложные срабатывания. По-умолчанию 30s
        DefaultMemoryPressureDurationSec = "20s";
        # При каком заполнении swap начинать действовать. По-умолчанию 90%
        SwapUsedLimit = "90%";
      };
    };
  };
}
