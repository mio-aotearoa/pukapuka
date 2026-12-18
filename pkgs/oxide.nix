{
  lib,
  stdenv,
  fetchFromGitHub,
}:

stdenv.mkDerivation rec {
  pname = "oxide";
  version = "unstable-2026-12-18";

  src = fetchFromGitHub {
    owner = "Eeems-Org";
    repo = "oxide";
    rev = "a676264b932fa1fbb1f5454c32bbbe6924479a1c";
    sha256 = "02i1y6mknigvjywznrbypcrdmc1p6xf7j30lwvkhfmzinizqr25k";
  };

  dontBuild = true;

  installPhase = ''
    runHook preInstall
    mkdir -p $out/share/oxide
    cp -r . $out/share/oxide/
    runHook postInstall
  '';

  meta = with lib; {
    description = "Desktop environment for the reMarkable tablet (Qt; build not yet wired)";
    homepage = "https://github.com/Eeems-Org/oxide";
    license = licenses.mit;
    platforms = platforms.linux;
  };
}
