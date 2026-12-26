{
  config,
  lib,
  pkgs,
  ghostty,
  ...
}:
###########################################################
#
# Ghostty Configuration
#
###########################################################
{
  xdg.configFile."ghostty/themes/Solarized Osaka".source =
    ../../../../.config/ghostty/themes + "/Solarized Osaka";

  programs.ghostty = {
    enable = true;
    package = pkgs.ghostty; # the stable version
    # package = ghostty.packages.${pkgs.system}.default; # the latest version
    enableBashIntegration = false;
    installBatSyntax = false;
    # installVimSyntax = true;
    settings = {
      font-family = "Maple Mono NF CN";
      font-size = 13;
      theme =
        if lib.versionOlder config.programs.ghostty.package.version "1.2.0" then
          "tokyonight_night"
        else
          "TokyoNight Night";
      selection-invert-fg-bg= true;
      bold-is-bright = true;
      minimum-contrast=2;
      background-opacity = 0.92;

      cursor-style = "block";
      cursor-style-blink = true;
      cursor-invert-fg-bg = true;
      cursor-opacity = .8;
      shell-integration-features = "no-cursor";

      term = "xterm-256color";
      gtk-titlebar = false;
    };
  };
}
