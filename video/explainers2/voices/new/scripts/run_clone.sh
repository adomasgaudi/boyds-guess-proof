S="C:/Users/fresh prince/AppData/Local/Temp/claude/s/946920764363/scratchpad"
export PYTHONIOENCODING=utf8 HF_HUB_OFFLINE=1
cd "$S/voice2"
echo "== qwen clone $(date +%T)"; "/c/Users/fresh prince/AppData/Local/Temp/claude/s/447231614840/scratchpad/voice2/qwen/Scripts/python.exe" scripts/qwen_clone.py "$S/voice2/models/qwen3-tts-1.7b-base" "$S/clone/ref_15s.wav" "$S/voice2/out" > qclone.log 2>&1; tail -c 300 qclone.log
echo "== cb clone $(date +%T)"; "/c/Users/fresh prince/AppData/Local/Temp/claude/s/447231614840/scratchpad/voice/venv/Scripts/python.exe" scripts/cb_clone.py "$S/clone/ref_15s.wav" "$S/voice2/out" > cbclone.log 2>&1; tail -c 300 cbclone.log
echo "== done $(date +%T)"
