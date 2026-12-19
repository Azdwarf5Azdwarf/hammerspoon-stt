#!/bin/bash
# Record from default mic, transcribe with whisper-cpp, output text
# Usage: stt.sh start | stt.sh stop

RECORDING="/tmp/hs_stt_recording.wav"
PID_FILE="/tmp/hs_stt_rec.pid"
MODEL="$HOME/.local/share/whisper-models/ggml-small.bin"
RESULT_FILE="/tmp/hs_stt_result.txt"

case "$1" in
  start)
    rm -f "$RECORDING" "$RESULT_FILE"
    /opt/homebrew/bin/sox -d -r 16000 -c 1 -b 16 "$RECORDING" &
    echo $! > "$PID_FILE"
    ;;
  stop)
    if [ -f "$PID_FILE" ]; then
      kill "$(cat "$PID_FILE")" 2>/dev/null
      rm -f "$PID_FILE"
      sleep 0.3
    fi
    if [ -f "$RECORDING" ] && [ -s "$RECORDING" ]; then
      /opt/homebrew/bin/whisper-cli -m "$MODEL" -f "$RECORDING" --no-timestamps -l auto 2>/dev/null \
        | sed '/^$/d' | sed 's/^[[:space:]]*//' > "$RESULT_FILE"
    else
      echo "" > "$RESULT_FILE"
    fi
    ;;
esac
