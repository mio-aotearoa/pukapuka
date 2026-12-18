{
  lib,
  stdenv,
  fetchFromGitHub,
}:

stdenv.mkDerivation rec {
  pname = "plato";
  version = "unstable-2026-12-18";

  src = fetchFromGitHub {
    owner = "baskerville";
    repo = "plato";
    rev = "7da89f296e58c7426692abb6fda16431b9631e60";
    sha256 = "1hkk6ciav0iqim8xvnyf41yj28la2cdvxjavn2vrq4sr2fbcf5ih";
  };

  dontBuild = true;

  installPhase = ''
    runHook preInstall
    mkdir -p $out/share/plato
    cp -r . $out/share/plato/
    runHook postInstall
  '';

  meta = with lib; {
    description = "Document reader for Kobo e-readers (Rust; cross-build not yet wired)";
    homepage = "https://github.com/baskerville/plato";
    license = licenses.agpl3Only;
    platforms = platforms.linux;
  };
}
