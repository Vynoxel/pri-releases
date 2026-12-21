# Pri Player

App Android chơi game PC: RPG Maker, Ren'Py, TyranoScript, KiriKiri, HTML5, Unity.

**Cài lần đầu:** nhận file `PriPlayer.apk` từ người chia sẻ rồi cài. Sau đó app tự cập nhật từ repo này
(`update.json` + các phần APK trong `apk/`).
Cần Android 8+, máy 64-bit.

Phần chạy game Windows dùng [Winlator](https://github.com/brunodev85/winlator) (LGPL-2.1) có sửa đổi — mã nguồn ở [`runtime/`](runtime/).

**Kho game (cách nhanh):** tạo một Release trong repo này và upload file game .zip/.7z/.rar (kèm ảnh bìa .jpg/.png cùng tên file, hoặc 1 ảnh nếu release chỉ có 1 game). App tự hiện game trong Kho game: tên, phiên bản, dung lượng, ảnh bìa lấy từ file; release 1 game thì lấy tên và ghi chú release làm tên và mô tả; có "18+" là game người lớn. Trong app, nút + ở Kho game thêm được repo GitHub khác hoặc link catalog.json.

**Kho game (tự viết):** `catalog.json` là danh sách game hiện trong mục Kho game của app. Mỗi game:

```json
{"id": "ten-game", "title": "Tên game", "engine": "Ren'Py", "version": "1.0", "size": 734003200,
 "cover": "https://…/cover.jpg", "url": "https://…/game.zip", "file": "ten-game.zip",
 "description": "Mô tả ngắn", "tags": ["Việt hóa"], "adult": false}
```

`url` là link https tới file .zip/.7z/.rar: link tải thẳng, hoặc link chia sẻ Google Drive, Mediafire, Pixeldrain, OneDrive, Dropbox (app tự bỏ qua trang xác nhận). `file`, `size` có thể bỏ trống, app tự lấy từ link. Mega chưa hỗ trợ. Chỉ đưa game bạn có quyền chia sẻ.
