{
  lib,
  stdenv,
  fetchFromGitHub,
}:

stdenv.mkDerivation rec {
  pname = "zen-os";
  version = "unstable-2026-12-18";

  src = fetchFromGitHub {
    owner = "xZenLabs";
    repo = "zen-os";
    rev = "d06a8a46a6e6916d97f67e8be62ca9106308a451";
    sha256 = "00k5xxj8cips4d2fm9gb89asm7hz5zkm5fw7jizgxc73rrr40zbg";
  };

  dontBuild = true;

  installPhase = ''
    runHook preInstall
    mkdir -p $out/share/zen-os
    cp -r . $out/share/zen-os/
    runHook postInstall
  '';

  meta = with lib; {
    description = "Clean minimal E-Reader interface layer for KOReader (Lua plugin)";
    homepage = "https://github.com/xZenLabs/zen-os";
    license = licenses.gpl3Only;
    platforms = platforms.linux;
  };
}
