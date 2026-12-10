#!/usr/bin/env -S fish --no-config

set -l OCAML_VERSION 5.3.0
set -l UNISON_VERSION 2.53.7
set -l TMP (mktemp -d); or exit 1

pkg upgrade -y
and pkg install -y binutils build-essential clang make git curl unzip libandroid-shmem
and curl -fL "https://github.com/ocaml/ocaml/archive/refs/tags/$OCAML_VERSION.tar.gz" | tar xz -C "$TMP"
and test "$pipestatus" = "0 0"
and cd "$TMP/ocaml-$OCAML_VERSION"
and ./configure --prefix="$PREFIX" --disable-warn-error --without-afl CC="clang --target="(uname -m)"-unknown-linux-android28" LDFLAGS="-landroid-shmem"
and make world
and make install
and ocaml --version
and ocamlc --version
and curl -fL "https://github.com/bcpierce00/unison/archive/refs/tags/v$UNISON_VERSION.tar.gz" | tar xz -C "$TMP"
and test "$pipestatus" = "0 0"
and cd "$TMP/unison-$UNISON_VERSION"
and make NATIVE=false
and make NATIVE=false install
and cd "$HOME"
and rm -rf "$TMP"
and unison -version
and echo "installation finished"
or exit 1
