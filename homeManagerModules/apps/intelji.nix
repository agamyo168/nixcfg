{
  pkgs,
  config,
  lib,
  ...
}:
{
  options.modules.jetbrains-idea.enable = lib.mkEnableOption "Intellij Enabled";
  config = lib.mkIf config.modules.jetbrains-idea.enable {
    home.packages = with pkgs; [
      jetbrains.idea
    ];
  };
}
