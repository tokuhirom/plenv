#!/bin/bash

set -e

PATH=ext/test-simple-bash/lib:$PWD/libexec:$PATH
source test-simple.bash tests 1

ok [ "$(plenv-completions commands)" == "--sh
--no-sh" ] \
    'plenv commands provides completions'
