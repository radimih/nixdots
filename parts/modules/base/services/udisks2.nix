# DBus-сервис, позволяющий приложениям запрашивать информацию
# об устройствах хранения данных и управлять ими.
{
  flake.modules.nixos.base = {

    services.udisks2.enable = true;
    };
  };
}
