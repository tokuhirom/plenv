#!/bin/bash

set -e

PATH=ext/test-simple-bash/lib:$PWD/bin:$PATH
source test-simple.bash tests 2

output="$(command plenv shell 5.38.0 2>&1 || true)"

hint=no
case "$output" in *"shell integration is not enabled"*) hint=yes ;; esac
no_such_command=no
case "$output" in *"no such command"*) no_such_command=yes ;; esac

ok [ "$hint" = yes ] \
    'plenv shell without plenv init explains what to do'
ok [ "$no_such_command" = no ] \
    'plenv shell without plenv init does not say "no such command"'
