#!/bin/bash
# Mo giao dien VieNeu-TTS (dung sau khi da chay file 01 mot lan)
cd "$(dirname "$0")" || exit 1
export PATH="$HOME/.local/bin:/opt/homebrew/bin:/usr/local/bin:$PATH"
echo "Dang mo VieNeu-TTS... giao dien se mo tai http://127.0.0.1:7860"
echo "Dong cua so Terminal nay de tat VieNeu."
(sleep 15; open http://127.0.0.1:7860) &
uv run vieneu-web
