#!/usr/bin/env bash

set -euo pipefail

set -x

SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )

r3name="r3lin"
if [[ "$(uname -s)" == "Darwin" ]]; then
	r3name=r3mac
fi

r3() {
	"$SCRIPT_DIR/$r3name" "$@" 2>/dev/null | dos2unix
}
export -f r3

for f in tests/test-*.r3 ; do
	r3 "$f"
done

echo "Tests done"
