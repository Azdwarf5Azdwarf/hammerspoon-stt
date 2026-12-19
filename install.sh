#!/bin/bash
set -e

DEST="$HOME/.hammerspoon"
MODEL_DIR="$HOME/.local/share/whisper-models"
MODEL="$MODEL_DIR/ggml-small.bin"

echo "==> Installing hammerspoon-stt"

# Deps
brew list hammerspoon &>/dev/null || brew install --cask hammerspoon
brew list whisper-cpp &>/dev/null || brew install whisper-cpp
brew list sox &>/dev/null || brew install sox

# Config
mkdir -p "$DEST"
cp init.lua "$DEST/init.lua"
cp stt.sh "$DEST/stt.sh"
chmod +x "$DEST/stt.sh"

# Model
if [ ! -f "$MODEL" ]; then
  echo "==> Downloading whisper small model (~465MB)..."
  mkdir -p "$MODEL_DIR"
  curl -L "https://huggingface.co/ggerganov/whisper.cpp/resolve/main/ggml-small.bin" -o "$MODEL"
fi

echo "==> Done. Launch Hammerspoon and press Ctrl+Alt+Cmd+Space to record."
echo "==> Grant Accessibility + Microphone permissions when prompted."
