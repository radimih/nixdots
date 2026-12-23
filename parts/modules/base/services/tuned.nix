# Сервис TuneD для тонкой настройки системы через профили.
# https://tuned-project.org/
#   tuned-adm list
{
  flake.modules.nixos.base =
    { config, lib, ...}:
    {
      services.tuned = {
        enable = true;
        ppdSupport = true;
        # Указываем, что PPD-профиль "balanced" должен соответствовать
        # TuneD-профилю "desktop".
        ppdSettings.profiles.balanced = "desktop";
      };
    };
}
