# Демон для предотвращения перегрева оборудования.
# ---
# https://manpages.debian.org/stretch/thermald/thermald.8
{
  flake.modules.nixos.base = {

    services.thermald.enable = true;
  };
}
