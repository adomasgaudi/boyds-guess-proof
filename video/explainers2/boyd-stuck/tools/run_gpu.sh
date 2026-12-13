#!/bin/bash
# Ming then Qwen on the GPU, one after the other (they do not fit together in 8 GB).
T="$HOME/.claude/voice-tools/tts"; B="$(cd "$(dirname "$0")/.." && pwd)"
export HF_HOME="$T/hf" HF_HUB_OFFLINE=1 PYTHONIOENCODING=utf8
cd "$B"
echo "== ming $(date +%T)"; "$T/ming/Scripts/python.exe" tools/gen_ming.py "$T/ming-src" "$T/hf/hub/models--inclusionAI--Ming-3.0-tts-0.5B/snapshots/ffd36ab5764c39c7e5565dfed66a3aeeced58ab9" build/jobs-ming.json cuda:0 "$@" 2>&1 | grep -v "it/s"
echo "== qwen $(date +%T)"; "$T/qwen/Scripts/python.exe" tools/gen_qwen.py build/jobs-qwen.json cuda:0 "$@" 2>&1 | grep -v "it/s"
echo "== done $(date +%T)"
