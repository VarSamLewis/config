# Time zone, locale and keyboard settings.
{ ... }:

{
  time.timeZone = "Europe/London";

  # Default system language.
  i18n.defaultLocale = "en_GB.UTF-8";

  # Force every locale category to British English for consistency.
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_GB.UTF-8";
    LC_IDENTIFICATION = "en_GB.UTF-8";
    LC_MEASUREMENT = "en_GB.UTF-8";
    LC_MONETARY = "en_GB.UTF-8";
    LC_NAME = "en_GB.UTF-8";
    LC_NUMERIC = "en_GB.UTF-8";
    LC_PAPER = "en_GB.UTF-8";
    LC_TELEPHONE = "en_GB.UTF-8";
    LC_TIME = "en_GB.UTF-8";
  };

  # Keymap for the virtual console (TTY), separate from the graphical keymap.
  console.keyMap = "uk";
}
