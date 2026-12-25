#!/bin/sh
# build-web.sh [folder of the original's files]
# Builds the browser version into enhanced-rust/dist. Needs the wasm32-unknown-unknown target, and wasm-bindgen-cli of the
# version in Cargo.lock. Any web server can serve dist/. With a folder, the files that Early Poptropica needs are copied from it
# into dist/files; without one the page asks for them. dist/ is never committed.
set -e
from=$1
[ -z "$from" ] || from=$(cd "$from" && pwd)
cd "$(dirname "$0")/../.."
cargo build --release --lib --target wasm32-unknown-unknown
rm -rf dist
wasm-bindgen --target web --no-typescript --out-name poptropica --out-dir dist target/wasm32-unknown-unknown/release/poptropica.wasm
cp crates/client/web/index.html crates/client/assets/OFL.txt dist/
if [ -n "$from" ]; then
    for part in char.swf gameplay.swf framework.swf avatar_head.swf avatar_body.swf avatarParts items popups/art scenes/islandEarly; do
        mkdir -p "dist/files/$(dirname "$part")"
        cp -r "$from/$part" "dist/files/$(dirname "$part")/"
    done
fi
du -sh dist dist/*
