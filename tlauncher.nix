{ pkgs, ... }:

{
  programs.nix-ld = {
    enable = true;

    libraries = with pkgs; [
      libxext
      libx11
      libxi
      libxrender
      libxtst
      freetype
      fontconfig
      gtk3
      glib
      libglvnd
      vulkan-loader
      pipewire
      libpulseaudio
      alsa-lib
    ];
  };
}
