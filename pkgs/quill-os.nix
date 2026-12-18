{
  lib,
  stdenv,
  fetchFromGitHub,
}:

stdenv.mkDerivation rec {
  pname = "quill-os";
  version = "unstable-2026-12-18";

  src = fetchFromGitHub {
    owner = "Quill-OS";
    repo = "rootfs";
    rev = "ed6c39483fae83785a40882d842fdfbde120ff6a";
    sha256 = "0cd399lp586m4a4y8x98a2rgjkq5cwki7kjqyd2nq3p49p2lf0i1";
  };

  dontBuild = true;
  dontFixup = true;

  installPhase = ''
    runHook preInstall
    mkdir -p $out/share/quill-os
    cp -r . $out/share/quill-os/
    runHook postInstall
  '';

  meta = with lib; {
    description = "Quill OS root filesystem (full OS for e-readers; not built here)";
    homepage = "https://quill-os.org";
    license = licenses.gpl2Plus;
    platforms = platforms.linux;
  };
}
