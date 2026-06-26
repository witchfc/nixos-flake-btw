{ pkgs, ... }: {
  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      stdenv.cc.cc.lib
      libGL
      libGLU
      openal
      libXxf86vm
      libX11
      libXext
      libXcursor
      libXrandr
      libXi
      libXinerama
      alsa-lib
      pulseaudio
      libtheora
      libvorbis
    ];
  };
}
