#!/bin/sh
# A stand-in smoke test: nothing is really running, so it checks that the
# version Pipemesh deployed (the build's version.txt) is this one.
set -e
env_name="${1:?environment}"
built="$(cat "${2:?the version file of the build}")"
version="$(cat app/VERSION)"
echo "checking $env_name: expecting $version"
sleep 10
[ "$built" = "$version" ] || { echo "$env_name got $built"; exit 1; }
echo "$env_name runs $version"
