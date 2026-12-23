{
  stdenvNoCC,
  fetchzip,
  makeWrapper,
}:
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "kotlin-lsp";
  version = "0.253.10629";
  src = fetchzip {
    # url = "https://download-cdn.jetbrains.com/kotlin-lsp/261.13587.0/kotlin-lsp-261.13587.0-linux-aarch64.zip";
    url = "https://download.jetbrains.com/language-server/kotlin-server/271.4960.0/kotlin-server-271.4960.0.tar.gz";
    sha256 = "sha256-zBE5jmeenGwErRfVEIAN0Xw+BAGrOS7L0vAG/IkhAvo=";
    stripRoot = false;
  };

  nativeBuildInputs = [
    makeWrapper
  ];

  installPhase = ''
    mkdir -p $out/bin $out/share
    cp -r $src/* $out/share/
    chmod +wx $out/share/kotlin-lsp.sh
    sed "s|\$JAVA_BIN|java|" $src/kotlin-lsp.sh | \
    sed "s|chmod.*||" > $out/share/kotlin-lsp.sh
    makeWrapper $out/share/kotlin-lsp.sh $out/bin/kotlin-lsp
  '';
})
