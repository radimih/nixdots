# Демон CUPS: поддержка сетевой печати и установка виртуального PDF-принтера.
# ---
# Web-интерфейс: http://localhost:631
{
  flake.modules.nixos.base = {

    services.printing = {
      enable = true;
      cups-pdf.enable = true;
      startWhenNeeded = true;
      stateless = true;
      webInterface = true;
    };
  };
}
