#!/bin/bash
# Wrapper to find the Pixi mojo binary environment dynamically

MOJO_BIN=$(find $(pwd) -name "mojo" -type f | grep "envs/default/bin/mojo" | head -n 1)

if [ -z "$MOJO_BIN" ]; then
    echo "Error: Mojo compiler not found in the local Pixi environment." >&2
    exit 1
fi

exec "$MOJO_BIN" "$@"
