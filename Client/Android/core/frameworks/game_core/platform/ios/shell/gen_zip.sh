#!/usr/bin/env bash

# ROOT_DIR="$PROJECT_DIR/../../../.."
ROOT_DIR="/data/zsyz.dev"

python $ROOT_DIR/client_core/frameworks/game_core/platform/ios/shell/deflateFiles.py "$ROOT_DIR/client_pack/release/update_ios_release/assets" "$ROOT_DIR/client_pack/pack_ios/assets"

