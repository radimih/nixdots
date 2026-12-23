{
  flake.modules.nixos.base =
    { config, lib, ...}:
    {
      # Только один менеджер питания! TLP может быть включен в nixos-hardware
      services.power-profiles-daemon.enable = lib.mkForce false;
      services.tlp.enable = lib.mkForce false;

      services.tuned = {
        enable = true;
        ppdSupport = true;
      };
    };
}
