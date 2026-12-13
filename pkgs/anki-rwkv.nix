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
  version = "26.11b1+fsrs7.build.124";

  sources = {
    linux-aarch64 = fetchurl {
      url = "https://github.com/JSchoreels/anki/releases/download/${version}/anki-${version}-linux-aarch64.tar.zst";
      hash = "sha256:9c5eb8d11a948dd99f00188f534e1521e8e56db581aa413a3c4ce24fd6bb5525";
    };
    linux-x86_64 = fetchurl {
      url = "https://github.com/JSchoreels/anki/releases/download/${version}/anki-${version}-linux-x86_64.tar.zst";
      hash = "sha256:dd3c606f7671f3461e12d54784a32c6e06435d7075d70b9aadd397a2e1b26c44";
    };

    # For some reason anki distributes completely separate dmg-files for the aarch64 version and the x86_64 version
    darwin-x86_64 = fetchurl {
      url = "https://github.com/JSchoreels/anki/releases/download/${version}/anki-${version}-mac-intel.dmg";
      hash = "sha256:181488f87080c74776583c511105cddea4adbc0efb48b8a0e363541c5582b797";
    };
    darwin-aarch64 = fetchurl {
      url = "https://github.com/JSchoreels/anki/releases/download/${version}/anki-${version}-mac-apple.dmg";
      hash = "sha256:9c5eb8d11a948dd99f00188f534e1521e8e56db581aa413a3c4ce24fd6bb5525";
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
