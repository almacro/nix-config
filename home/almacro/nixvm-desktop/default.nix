{ nhModules, ... }:
{
  imports = [
    # Core only, like nixvm. Desktop GUI apps are installed at the system
    # level (hosts/nixvm-desktop); add per-user desktop config/packages here.
    "${nhModules}/core"
  ];
}
