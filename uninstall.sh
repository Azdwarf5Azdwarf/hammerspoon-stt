#!/bin/bash
set -e
echo "==> Removing hammerspoon-stt config"
rm -f "$HOME/.hammerspoon/init.lua" "$HOME/.hammerspoon/stt.sh"
echo "==> Config removed. Hammerspoon, whisper-cpp, sox left installed."
echo "==> To remove the model: rm ~/.local/share/whisper-models/ggml-small.bin"
