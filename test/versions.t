#!/bin/bash

set -e

PATH=ext/test-simple-bash/lib:$PWD/libexec:$PATH
source test-simple.bash tests 1

PLENV_ROOT="$(mktemp -d)"
export PLENV_ROOT
trap 'rm -rf "$PLENV_ROOT"' EXIT
for v in 5.10.1 5.8.9 "5.36.0 thread" perl-5.20.0 5.38.0; do
    mkdir -p "$PLENV_ROOT/versions/$v"
done

expected="5.8.9
5.10.1
perl-5.20.0
5.36.0 thread
5.38.0"

ok [ "$(plenv-versions --bare)" == "$expected" ] \
    'versions are sorted numerically'
