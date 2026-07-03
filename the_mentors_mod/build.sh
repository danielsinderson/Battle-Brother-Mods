#!/usr/bin/env bash
#
# Builds The Mentors origin into a distributable .zip.
#
# Battle Brothers happily loads raw, uncompiled .nut scripts from a mod .zip, so
# no modkit/masscompile step is required - we just need a zip whose top-level
# entry is the "scripts" directory. (Pre-compiling to .cnut with the Windows
# modkit is only a load-time optimization; it is optional.)
#
# Usage: ./build.sh
# Output: dist/the_mentors_origin_<version>.zip

set -euo pipefail

modname="the_mentors_origin"
version="1.0.0"

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$here"

if ! command -v zip >/dev/null 2>&1; then
	echo "Error: 'zip' is not installed. Install it with e.g. 'sudo apt install zip'." >&2
	exit 1
fi

mkdir -p dist
out="dist/${modname}_${version}.zip"
rm -f "$out"

# Zip the scripts tree so the archive contains scripts/... at its root.
# -X strips extra file attributes for a cleaner, reproducible archive.
zip -r -X "$out" scripts >/dev/null

echo "Built $out"
echo "Install by copying it (unzipped) into your Battle Brothers 'data' directory."
