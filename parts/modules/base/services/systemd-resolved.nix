# systemd-resolved. Нужен в том числе для корректной работы OpenVPN3.
{
  flake.modules.nixos.base = {

    services.resolved.enable = true;
  };
}
