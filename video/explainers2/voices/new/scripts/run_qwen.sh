O="/c/Users/fresh prince/AppData/Local/Temp/claude/s/447231614840/scratchpad/voice2"
N="C:/Users/fresh prince/AppData/Local/Temp/claude/s/946920764363/scratchpad/voice2"
export HF_HOME="C:/Users/fresh prince/AppData/Local/Temp/claude/s/447231614840/scratchpad/voice2/hf" HF_HUB_OFFLINE=1 PYTHONIOENCODING=utf8
cd "$N"
echo "== qwen custom $(date +%T)"; "$O/qwen/Scripts/python.exe" scripts/qwen_gen.py "$N/out" custom ryan aiden > qwen1.log 2>&1; tail -c 300 qwen1.log
echo "== qwen design $(date +%T)"; "$O/qwen/Scripts/python.exe" scripts/qwen_gen.py "$N/out" design designed-presenter > qwen2.log 2>&1; tail -c 300 qwen2.log
echo "== done $(date +%T)"
