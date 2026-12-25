{
  stdenvNoCC,
  fetchzip,
  makeWrapper,
  jdk,
}:
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "kotlin-lsp";
  version = "0.271.4960";
  src = fetchzip {
    # url = "https://download-cdn.jetbrains.com/kotlin-lsp/261.13587.0/kotlin-lsp-261.13587.0-linux-aarch64.zip";
    url = "https://download.jetbrains.com/language-server/kotlin-server/271.4960.0/kotlin-server-271.4960.0.tar.gz";
    sha256 = "sha256-zBE5jmeenGwErRfVEIAN0Xw+BAGrOS7L0vAG/IkhAvo=";
    stripRoot = true;
  };

  nativeBuildInputs = [ makeWrapper ];

  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin $out/share/kotlin-lsp
    cp -r $src/. $out/share/kotlin-lsp/
    chmod -R u+w $out/share/kotlin-lsp

    script_path=$(find "$out/share/kotlin-lsp" -maxdepth 3 -name "kotlin-lsp.sh" | head -n 1)
    if [ -z "$script_path" ]; then
      echo "kotlin-lsp.sh not found under $out/share/kotlin-lsp"
      exit 1
    fi

    sed -i -E \
      -e 's|\$?\{?JAVA_BIN\}?|java|g' \
      -e '/chmod/d' \
      "$script_path"
    chmod +x "$script_path"

    makeWrapper "$script_path" $out/bin/kotlin-lsp \
      --prefix PATH : "${jdk}/bin"

    runHook postInstall
  '';
})
