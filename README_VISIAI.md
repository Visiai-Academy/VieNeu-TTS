# VieNeu-TTS - bản dùng trong VISIAI Academy

- Bản gốc: https://github.com/pnnbao97/VieNeu-TTS, phiên bản **3.8.7** (commit e5013a1, 06/12/2026), không sửa mã.
- Giấy phép Apache 2.0: giữ `LICENSE`, `NOTICE`; ghi nguồn "VieNeu-TTS - Phạm Nguyễn Ngọc Bảo" ở phần mô tả hoặc credit khi phát hành video.
- Dùng cho skill `visiai-tao-video` (giọng đọc tầng 0, 25 giọng VieNeu). Skill tự tìm bản cài ở `~/AI_Projects/VieNeu-TTS` (máy cần có `.venv` sau khi chạy `uv sync`).
- Repo này chỉ giữ mã. Model giọng (khoảng 580 MB) tải từ HuggingFace ở lần chạy đầu, nằm trong `~/.cache/huggingface`, không đưa lên GitHub.

## Thêm của VISIAI (chỉ cho máy Mac)

- `01_Cai-Dat-Va-Tai-Model.command`: cài uv, `uv sync`, tải model, đọc thử một câu, mở giao diện web.
- `02_Mo-VieNeu.command`: mở giao diện web VieNeu tại http://127.0.0.1:7860 (chỉ máy đó dùng).

Nhánh `visiai` là nhánh của công ty. Lên bản mới: kéo bản gốc về, thay mã, giữ 3 file trên.
