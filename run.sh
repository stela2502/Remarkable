#!/bin/bash
set -e
foldername=$(dirname "$(readlink -f "$0")")
export PYTHONPATH="$foldername:$foldername/remarkable:$foldername/remarkable_lib${PYTHONPATH:+:$PYTHONPATH}"
exec /usr/bin/python3 "$foldername/bin/remarkable" "$@"
