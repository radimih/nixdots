# fwupd: https://github.com/fwupd/fwupd
{
  flake.modules.nixos.base = {

    services.fwupd.enable = true;
  };
}
