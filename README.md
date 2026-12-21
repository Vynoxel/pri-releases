# Pri Player

App Android chơi game PC: RPG Maker, Ren'Py, TyranoScript, KiriKiri, HTML5, Unity.

**Cài lần đầu:** nhận file `PriPlayer.apk` từ người chia sẻ rồi cài. Sau đó app tự cập nhật từ repo này
(`update.json` + các phần APK trong `apk/`).
Cần Android 8+, máy 64-bit.

Phần chạy game Windows dùng [Winlator](https://github.com/brunodev85/winlator) (LGPL-2.1) có sửa đổi — mã nguồn ở [`runtime/`](runtime/).

**Kho game:** `catalog.json` là danh sách game hiện trong mục Kho game của app. Mỗi game:

```json
{"id": "ten-game", "title": "Tên game", "engine": "Ren'Py", "version": "1.0", "size": 734003200,
 "cover": "https://…/cover.jpg", "url": "https://…/game.zip", "file": "ten-game.zip",
 "description": "Mô tả ngắn", "tags": ["Việt hóa"], "adult": false}
```

`url` phải là link tải trực tiếp (https) tới file .zip/.7z/.rar. Chỉ đưa game bạn có quyền chia sẻ.
