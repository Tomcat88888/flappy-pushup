#!/usr/bin/env bash
set -euo pipefail

# Download MediaPipe Tasks Vision JS/WASM + PoseLandmarker Lite model locally
# (Optional: index.html automatically falls back to CDN if vendor/mediapipe is absent)
ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
TARGET="$ROOT_DIR/vendor/mediapipe"
MP_VER="0.10.14"

mkdir -p "$TARGET/wasm"

echo "Downloading @mediapipe/tasks-vision@${MP_VER} assets into $TARGET ..."
curl -fsSL "https://cdn.jsdelivr.net/npm/@mediapipe/tasks-vision@${MP_VER}/vision_bundle.mjs" -o "$TARGET/vision_bundle.mjs"
curl -fsSL "https://cdn.jsdelivr.net/npm/@mediapipe/tasks-vision@${MP_VER}/wasm/vision_wasm_internal.js" -o "$TARGET/wasm/vision_wasm_internal.js"
curl -fsSL "https://cdn.jsdelivr.net/npm/@mediapipe/tasks-vision@${MP_VER}/wasm/vision_wasm_internal.wasm" -o "$TARGET/wasm/vision_wasm_internal.wasm"
curl -fsSL "https://cdn.jsdelivr.net/npm/@mediapipe/tasks-vision@${MP_VER}/wasm/vision_wasm_nosimd_internal.js" -o "$TARGET/wasm/vision_wasm_nosimd_internal.js"
curl -fsSL "https://cdn.jsdelivr.net/npm/@mediapipe/tasks-vision@${MP_VER}/wasm/vision_wasm_nosimd_internal.wasm" -o "$TARGET/wasm/vision_wasm_nosimd_internal.wasm"
curl -fsSL "https://storage.googleapis.com/mediapipe-models/pose_landmarker/pose_landmarker_lite/float16/1/pose_landmarker_lite.task" -o "$TARGET/pose_landmarker_lite.task"

echo "Done! Local MediaPipe assets are ready."
ls -lh "$TARGET" "$TARGET/wasm"
