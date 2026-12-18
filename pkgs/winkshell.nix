{
  lib,
  stdenv,
  fetchFromGitHub,
}:

stdenv.mkDerivation rec {
  pname = "winkshell";
  version = "unstable-2022-12-06";

  src = fetchFromGitHub {
    owner = "hmpthcs";
    repo = "WinkShell";
    rev = "b1b2b5f1c5a1be717b95a4dc727a9584c2b40ea4";
    sha256 = "0pc2611n563bdgvgfl4lw6nhfqk44hrv5klmj7j63pa563l48yw6";
  };

  dontBuild = true;

  installPhase = ''
    runHook preInstall
    mkdir -p $out/share/winkshell
    cp -r . $out/share/winkshell/
    # Expose scripts on PATH
    mkdir -p $out/bin
    if [ -d usr/local/bin ]; then
      for f in usr/local/bin/*; do
        [ -f "$f" ] || continue
        install -m755 "$f" "$out/bin/$(basename "$f")"
      done
    fi
    if [ -d scripts.old ]; then
      :
    fi
    runHook postInstall
  '';

  meta = with lib; {
    description = "Collected applications, configurations and scripts for a wlroots compositor on EPD (e-ink) displays (sway)";
    homepage = "https://github.com/hmpthcs/WinkShell";
    license = licenses.mit;
    platforms = platforms.linux;
  };
}
