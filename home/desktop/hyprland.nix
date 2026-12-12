{ pkgs, inputs, ... }:

let
  cfg = inputs.hypr-dotfiles;
in
{
  xdg.configFile = {
    "hypr/hyprland.lua".source = "${cfg}/hyprland.lua";
    "hypr/config".source = "${cfg}/config";
    "hypr/binds".source = "${cfg}/binds";
    "hypr/rules".source = "${cfg}/rules";
  };

  home.packages = with pkgs; [
    libnotify
    psmisc
  ];
}
