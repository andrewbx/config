{ pkgs }:

pkgs.stdenvNoCC.mkDerivation {
  pname = "antigravity-cli";
  version = "1.5.19";

  src = pkgs.fetchurl {
    url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.5.19-4821414830800896/linux-x64/cli_linux_x64.tar.gz";
    hash = "sha512-gWDabO7yt7YrtKYwtUs/tO5Sgzd1CSMHNogMS6SBXoSKJc80aVSpgTS2R+svXTTgNk53+/dDZ//X3CnFJd3YLQ==";
  };

  nativeBuildInputs = [
    pkgs.gnutar
    pkgs.gzip
  ];

  dontUnpack = true;

  installPhase = ''
    mkdir -p $out/bin
    tar -xzf $src -C "$TMPDIR"
    install -m755 "$TMPDIR/antigravity" "$out/bin/agy"
  '';

  meta = {
    description = "Google Antigravity CLI";
    homepage = "https://antigravity.google/";
    platforms = [ "x86_64-linux" ];
    mainProgram = "agy";
  };
}
