#!/bin/sh
set -eu

BIN=$(cabal list-bin hs-path2tsv-ext | head -n 1)

if ! test -x "$BIN"; then
	echo "Error: executable not found or not executable: $BIN"
	exit 1
fi

find . -type f |
	sed -n -e '/dist-newstyle/d' -e '/\.git/d' -e 'p' |
	"$BIN" |
	sort
