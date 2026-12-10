{
  self,
  emacs,
  eself,
}:

let
  nativeSrc = self.fetchFromGitHub (builtins.fromJSON (builtins.readFile ./native-src.json));
in
(self.lib.makeScope eself.newScope (
  etafSelf:
  import ./etaf-generated.nix {
    callPackage = etafSelf.callPackage;
  }
)).overrideScope
  (
    _etafSelf: etafSuper: {
      etaf-doc = etafSuper.etaf-doc.overrideAttrs (old: {
        nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [
          self.pkg-config
          self.python3
        ];
        buildInputs =
          (old.buildInputs or [ ])
          ++ self.lib.optionals self.stdenv.hostPlatform.isLinux [
            self.cairo
            self.fontconfig
            self.pango
          ];
        postInstall = (old.postInstall or "") + ''
          nativeDir="$TMPDIR/etaf-doc-native"
          cp -r "${nativeSrc}/packages/etaf-doc/native" "$nativeDir"
          chmod -R u+w "$nativeDir"
          make -C "$nativeDir" \
            EMACS="${emacs}/bin/emacs" \
            EMACS_INCLUDE="${emacs}/include" \
            PYTHON="${self.python3}/bin/python3" \
            CC="$CC"
          mkdir -p "$out/share/emacs/site-lisp/elpa/etaf-doc-${old.version}/native"
          cp "$nativeDir"/etaf-md-typeset-native.* \
            "$out/share/emacs/site-lisp/elpa/etaf-doc-${old.version}/native/"
        '';
      });
    }
  )
