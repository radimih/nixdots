# Демон, помогающий балансировать нагрузку на ЦП, создаваемую
# прерываниями, между всеми процессорами системы.
# ---
# https://github.com/Irqbalance/irqbalance
{
  flake.modules.nixos.base = {

    services.irqbalance.enable = true;
  };
}
