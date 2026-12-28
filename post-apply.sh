#!/bin/sh
# Run from the source checkout after a successful chezmoi apply.
set -eu
cd "$HOME"
mise install
polytoken update
