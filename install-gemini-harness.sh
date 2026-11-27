#!/bin/sh
# Registers the Gemini CLI community harness with OpenRig.
#   - links harness/gemini/openrig-gemini-launch into BIN_DIR (default ~/.local/bin), which must be on PATH
#   - copies harness/gemini/gemini.yaml into $OPENRIG_HOME/community-harnesses/
# Keep this clone where it is: the launcher finds seat guidance through the symlink.
set -eu
here=$(cd "$(dirname "$0")" && pwd -P)
bin_dir="${BIN_DIR:-$HOME/.local/bin}"
home="${OPENRIG_HOME:-$HOME/.openrig}"
command -v gemini >/dev/null 2>&1 || { echo "gemini CLI not found on PATH; install it first" >&2; exit 1; }
mkdir -p "$bin_dir" "$home/community-harnesses"
ln -sf "$here/harness/gemini/openrig-gemini-launch" "$bin_dir/openrig-gemini-launch"
cp "$here/harness/gemini/gemini.yaml" "$home/community-harnesses/gemini.yaml"
case ":$PATH:" in *":$bin_dir:"*) ;; *) echo "note: add $bin_dir to PATH (the OpenRig daemon must see it too)" ;; esac
echo "installed. check with: rig community-harness list"
