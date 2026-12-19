class HammerspoonStt < Formula
  desc "Local speech-to-text for macOS via Hammerspoon + whisper.cpp"
  homepage "https://github.com/Azdwarf5Azdwarf/hammerspoon-stt"
  url "https://github.com/Azdwarf5Azdwarf/hammerspoon-stt/archive/refs/heads/main.tar.gz"
  version "0.1.0"
  license "MIT"

  depends_on "whisper-cpp"
  depends_on "sox"
  depends_on :macos

  def install
    libexec.install "init.lua", "stt.sh"
    chmod 0755, libexec/"stt.sh"

    (bin/"hammerspoon-stt-install").write <<~SH
      #!/bin/bash
      set -e
      DEST="$HOME/.hammerspoon"
      MODEL_DIR="$HOME/.local/share/whisper-models"
      MODEL="$MODEL_DIR/ggml-small.bin"

      echo "==> Installing hammerspoon-stt config"
      mkdir -p "$DEST"
      cp "#{libexec}/init.lua" "$DEST/init.lua"
      cp "#{libexec}/stt.sh" "$DEST/stt.sh"
      chmod +x "$DEST/stt.sh"

      if [ ! -f "$MODEL" ]; then
        echo "==> Downloading whisper small model (~465MB)..."
        mkdir -p "$MODEL_DIR"
        curl -L "https://huggingface.co/ggerganov/whisper.cpp/resolve/main/ggml-small.bin" -o "$MODEL"
      fi

      echo "==> Done. Launch Hammerspoon, press Ctrl+Alt+Cmd+Space to record."
      echo "==> Grant Accessibility + Microphone permissions when prompted."
    SH
    chmod 0755, bin/"hammerspoon-stt-install"
  end

  def caveats
    <<~EOS
      After install, run:
        hammerspoon-stt-install

      This copies the config to ~/.hammerspoon/ and downloads the
      whisper model if needed. You also need Hammerspoon.app:
        brew install --cask hammerspoon
    EOS
  end
end
