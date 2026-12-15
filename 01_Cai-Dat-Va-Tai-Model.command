#!/bin/bash
# Cai dat VieNeu-TTS v3 Turbo + tai model giong doc + doc thu 1 cau
cd "$(dirname "$0")" || exit 1
export PATH="$HOME/.local/bin:/opt/homebrew/bin:/usr/local/bin:$PATH"

echo "=================================================="
echo " BUOC 1/4: Kiem tra uv (trinh quan ly Python)"
echo "=================================================="
if ! command -v uv >/dev/null 2>&1; then
  echo "Chua co uv - dang cai tu astral.sh (trang chinh thuc cua uv)..."
  curl -LsSf https://astral.sh/uv/install.sh | sh || { echo "LOI: khong cai duoc uv"; read -r -p "Nhan Enter de dong..."; exit 1; }
  export PATH="$HOME/.local/bin:$PATH"
fi
uv --version

echo "=================================================="
echo " BUOC 2/4: Cai thu vien (ban CPU/macOS, khong can GPU)"
echo "=================================================="
uv sync || { echo "LOI o buoc uv sync"; read -r -p "Nhan Enter de dong..."; exit 1; }

echo "=================================================="
echo " BUOC 3/4: Tai model VieNeu-TTS v3 Turbo + doc thu"
echo " (lan dau tai tu HuggingFace, mat vai phut)"
echo "=================================================="
mkdir -p outputs
uv run python - <<'PY'
from vieneu import Vieneu
tts = Vieneu()   # mac dinh: v3 Turbo, 48 kHz, chay CPU qua ONNX
print("\nCac giong co san:")
for label, voice_id in tts.list_preset_voices():
    print(" -", label)
audio = tts.infer("Xin chào, tôi là giọng đọc VieNeu, đang chạy ngay trên máy Mac mini của VISIAI Academy.")
tts.save(audio, "outputs/ThuGiong_VieNeu.wav")
print("\nDA TAI XONG MODEL. File doc thu: outputs/ThuGiong_VieNeu.wav")
PY
[ -f outputs/ThuGiong_VieNeu.wav ] && afplay outputs/ThuGiong_VieNeu.wav

echo "=================================================="
echo " BUOC 4/4: Mo giao dien web tai http://127.0.0.1:7860"
echo " (dong cua so Terminal nay de tat VieNeu)"
echo "=================================================="
(sleep 15; open http://127.0.0.1:7860) &
uv run vieneu-web
