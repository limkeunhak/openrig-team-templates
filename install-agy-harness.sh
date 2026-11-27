#!/bin/sh
# Registers the Antigravity CLI (agy) community harness with OpenRig.
#   - links harness/agy/openrig-agy-launch into BIN_DIR (default ~/.local/bin), which must be on PATH
#   - copies harness/agy/agy.yaml into $OPENRIG_HOME/community-harnesses/
# Keep this clone where it is: the launcher finds seat guidance through the symlink.
set -eu
here=$(cd "$(dirname "$0")" && pwd -P)
bin_dir="${BIN_DIR:-$HOME/.local/bin}"
home="${OPENRIG_HOME:-$HOME/.openrig}"
command -v agy >/dev/null 2>&1 || { echo "agy (Antigravity CLI) not found on PATH; install it first" >&2; exit 1; }
mkdir -p "$bin_dir" "$home/community-harnesses"
ln -sf "$here/harness/agy/openrig-agy-launch" "$bin_dir/openrig-agy-launch"
cp "$here/harness/agy/agy.yaml" "$home/community-harnesses/agy.yaml"
case ":$PATH:" in *":$bin_dir:"*) ;; *) echo "note: add $bin_dir to PATH (the OpenRig daemon must see it too)" ;; esac
echo "installed. check with: rig community-harness list"
