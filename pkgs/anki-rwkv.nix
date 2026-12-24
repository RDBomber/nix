{
  fetchurl,
  stdenv,
  lib,
  buildFHSEnv,
  appimageTools,
  writeShellScript,
  anki,
  undmg,
  zstd,
  cacert,
  commandLineArgs ? [ ],
}:

let
  pname = "anki-rwkv-bin";
  # Update hashes for both Linux and Darwin!
  version = "26.11b1+fsrs7.build.127";

  sources = {
    linux-aarch64 = fetchurl {
      url = "https://github.com/JSchoreels/anki/releases/download/${version}/anki-${version}-linux-aarch64.tar.zst";
      hash = "sha256:d5b90aac3c7343719e50776874bee8e1a409302a87dcf81f618774a17801ff75";
    };
    linux-x86_64 = fetchurl {
      url = "https://github.com/JSchoreels/anki/releases/download/${version}/anki-${version}-linux-x86_64.tar.zst";
      hash = "sha256:50a5a40eadba3eff1b5be433b524561b3ccba10f5280b8e222685bff828b1f51";
    };


    darwin-x86_64 = fetchurl {
      url = "https://github.com/JSchoreels/anki/releases/download/${version}/anki-${version}-mac-intel.dmg";
      hash = "sha256:4feec6f4663acccf840098d9c63a7b21604bd6097d9108c4705fb7149214e056";
    };
    darwin-aarch64 = fetchurl {
      url = "https://github.com/JSchoreels/anki/releases/download/${version}/anki-${version}-mac-apple.dmg";
      hash = "sha256:1e8300aef1e02a2941f68ce13af8b2743acf779e8061cd8398011f67e2b620d2";
    };
  };

  unpacked = stdenv.mkDerivation {
    inherit pname version;

    nativeBuildInputs = [ zstd ];
    src = if stdenv.hostPlatform.isAarch64 then sources.linux-aarch64 else sources.linux-x86_64;

    installPhase = ''
      runHook preInstall

      xdg-mime () {
        echo Stubbed!
      }
      export -f xdg-mime

      PREFIX=$out bash install.sh

      runHook postInstall
    '';
  };

  meta = {
    inherit (anki.meta)
      license
      homepage
      description
      mainProgram
      longDescription
      ;
    platforms = [
      "x86_64-linux"
      "aarch64-linux"
      "aarch64-darwin"
    ];
    maintainers = with lib.maintainers; [
      rdbomber
    ];
  };

  passthru = {
    inherit sources;
  };

  fhsEnvAnki = buildFHSEnv (
    appimageTools.defaultFhsEnvArgs
    // {
      inherit pname version;

      profile = ''
        # anki vendors QT and mixing QT versions usually causes crashes
        unset QT_PLUGIN_PATH
        # anki uses the system ssl cert, without it plugins do not download/update
        export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
      '';

      # Dependencies of anki
      targetPkgs =
        pkgs:
        (with pkgs; [
          libxkbfile
          libxshmfence
          libxcb-cursor
          krb5
          zstd
        ]);

      runScript = writeShellScript "anki-wrapper.sh" ''
        exec ${unpacked}/bin/anki ${lib.strings.escapeShellArgs commandLineArgs} "$@"
      '';

      extraInstallCommands = ''
        ln -s ${pname} $out/bin/anki

        mkdir -p $out/share
        cp -R ${unpacked}/share/applications \
          ${unpacked}/share/man \
          ${unpacked}/share/pixmaps \
          $out/share/
      '';

      inherit meta passthru;
    }
  );
in

if stdenv.hostPlatform.isLinux then
  fhsEnvAnki
else
  stdenv.mkDerivation {
    inherit pname version passthru;

    src = if stdenv.hostPlatform.isAarch64 then sources.darwin-aarch64 else sources.darwin-x86_64;

    nativeBuildInputs = [ undmg ];
    sourceRoot = ".";

    installPhase = ''
      mkdir -p $out/Applications/
      cp -a Anki.app $out/Applications/
    '';

    inherit meta;
  }
