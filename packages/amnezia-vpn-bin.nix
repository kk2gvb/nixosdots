{ lib
, stdenv
, fetchurl
, p7zip
, autoPatchelfHook

, glib
, libGL
, libglvnd
, libdrm
, mesa
, libgbm

, libxkbcommon
, libxcb
, xcbutil
, xcbutilcursor
, xcbutilerrors
, xcbutilimage
, xcbutilkeysyms
, xcbutilrenderutil
, xcbutilwm

, fontconfig
, freetype
, harfbuzz
, pango
, cairo
, gtk3
, gdk-pixbuf
, atk

, zstd
, krb5
, brotli
, dbus
}:

stdenv.mkDerivation rec {
  pname = "amnezia-vpn-bin";
  version = "5.0.1.5";

  src = fetchurl {
    url = "https://github.com/amnezia-vpn/amnezia-client/releases/download/${version}/AmneziaVPN_${version}_linux_x64.run";
    hash = "sha256-3bRx774UkjKqmMdVNPmNQhFLFf3Hl2gC+P6uujILx5E=";
  };

  nativeBuildInputs = [
    p7zip
    autoPatchelfHook
  ];

  buildInputs = [
    glib
    libGL
    libglvnd
    libdrm
    mesa
    libgbm

    libxkbcommon
    # libxkbcommon.lib
    # libxkbcommon-x11

    libxcb
    xcbutil
    xcbutilcursor
    xcbutilerrors
    xcbutilimage
    xcbutilkeysyms
    xcbutilrenderutil
    xcbutilwm

    fontconfig
    freetype
    harfbuzz
    pango
    cairo

    gtk3
    gdk-pixbuf
    atk

    zstd
    krb5
    brotli

    dbus
  ];

  dontUnpack = true;

  installPhase = ''
    runHook preInstall

    mkdir -p "$out"

    dd if="$src" of=payload-1.7z bs=1 skip=36691058 count=25505643 status=none
    dd if="$src" of=payload-2.7z bs=1 skip=62196741 count=31685301 status=none
    dd if="$src" of=payload-3.7z bs=1 skip=93882082 count=787746 status=none
    dd if="$src" of=payload-4.7z bs=1 skip=94669868 count=971313 status=none
    dd if="$src" of=payload-5.7z bs=1 skip=95641221 count=709260 status=none
    dd if="$src" of=payload-6.7z bs=1 skip=96350521 count=29894 status=none

    for payload in \
      payload-1.7z \
      payload-2.7z \
      payload-3.7z \
      payload-4.7z \
      payload-5.7z \
      payload-6.7z
    do
      7z x "$payload" -o"$out"
    done

    runHook postInstall
  '';

  postInstall = ''
    mkdir -p "$out/bin"

    ln -s "$out/bin/AmneziaVPN" "$out/bin/amnezia-vpn"

    mkdir -p "$out/share/applications"
    cp "$out/AmneziaVPN.desktop" \
       "$out/share/applications/AmneziaVPN.desktop"

    mkdir -p "$out/share/pixmaps"
    cp "$out/AmneziaVPN.png" \
       "$out/share/pixmaps/AmneziaVPN.png"

    substituteInPlace "$out/share/applications/AmneziaVPN.desktop" \
      --replace-fail "Exec=AmneziaVPN" \
                       "Exec=$out/bin/amnezia-vpn" \
      --replace-fail "Icon=/usr/share/pixmaps/AmneziaVPN.png" \
                       "Icon=$out/share/pixmaps/AmneziaVPN.png"
  '';

  meta = {
    description = "AmneziaVPN binary client";
    homepage = "https://github.com/amnezia-vpn/amnezia-client";
    license = lib.licenses.gpl3Only;
    platforms = [ "x86_64-linux" ];
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    mainProgram = "amnezia-vpn";
  };
}
