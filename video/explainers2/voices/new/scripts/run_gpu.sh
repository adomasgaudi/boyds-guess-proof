O="/c/Users/fresh prince/AppData/Local/Temp/claude/s/447231614840/scratchpad/voice2"
N="C:/Users/fresh prince/AppData/Local/Temp/claude/s/946920764363/scratchpad/voice2"
OS="C:/Users/FRESHP~1/AppData/Local/Temp/claude/s/447231~1/SCRATC~1/voice2"
export HF_HOME="$O/hf" HF_HUB_OFFLINE=1 PYTHONIOENCODING=utf8
cd "$N"
echo "== ming $(date +%T)"; "$O/ming/Scripts/python.exe" scripts/ming_gen.py "$O/ming-src" "$N/out" "$O/hf/hub/models--inclusionAI--Ming-3.0-tts-0.5B/snapshots/ffd36ab5764c39c7e5565dfed66a3aeeced58ab9" uk_charlotte designed-presenter > ming.log 2>&1; tail -c 400 ming.log
echo "== magpie $(date +%T)"
export MP_CODEC="$OS/ns/nvidia/nemo-nano-codec-22khz-1.89kbps-21.5fps/fc00890b604aa2de298d2641ffc6c5f6caf8c4d7/nemo_nano_codec_22khz_1.89kbps_21.5fps.decoder.f16.gguf"
export MP_TOK="$OS/ns/nvidia/magpie_tts_multilingual_357m/19806879b16d3f2ccf28fb112b1bcd16a3c7923e/tokenizer"
python scripts/magpie_gen.py "$O/nemo-speech/vk/nemo-speech-0.3.1-windows-x86_64-vulkan/bin/nemo-speech.exe" "$N/out" "$OS/nemo-speech/models/magpie.q8_0.gguf" 'C:\Users\FRESHP~1\AppData\Local\Temp\claude\s\946920~1\SCRATC~1\voice2' > magpie.log 2>&1; tail -c 600 magpie.log
echo "== done $(date +%T)"
