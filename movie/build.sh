#!/usr/bin/env sh
# Rebuilds markers.gfx from Main.hx (needs Haxe 4, python3 and a VIper checkout in VIPER_DIR).
# Uncompressed AS3, 1920x1080, pure axis-aligned drawRect quads (100% D3D12-safe).
set -eu
cd "$(dirname "$0")"
haxe -cp . -main Main -swf markers.swf -swf-version 10 -D swf-header=1920:1080:30:000000 -D no-swf-compress \
  -D swf-script-timeout=5 --macro 'addGlobalMetadata("flash.Boot", "@:build(HudBuild.rootFields())", false)' "$@"
python3 -I "${VIPER_DIR:?set VIPER_DIR to a VIper checkout}/crates/viper/menu/swf2gfx.py" markers.swf markers.gfx
rm -f markers.swf
printf 'markers.gfx: %s bytes, header %s\n' "$(wc -c < markers.gfx | tr -d ' ')" "$(head -c 3 markers.gfx)"
