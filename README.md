# Pri Player

App Android chơi game PC: RPG Maker, Ren'Py, TyranoScript, KiriKiri, HTML5, Unity.

**Cài lần đầu:** nhận file `PriPlayer.apk` từ người chia sẻ rồi cài. Sau đó app tự cập nhật từ repo này
(`update.json` + các phần APK trong `apk/`).
Cần Android 8+, máy 64-bit.

Phần chạy game Windows dùng [Winlator](https://github.com/brunodev85/winlator) (LGPL-2.1) có sửa đổi — mã nguồn ở [`runtime/`](runtime/).

**Kho game** (mọi máy cài app đều thấy). Có 3 cách, dùng cách nào cũng được:

1. **Thư mục chia sẻ:** thêm link thư mục Google Drive, Mediafire hoặc Pixeldrain (để công khai) vào `"sources"` trong `catalog.json`:
   ```json
   {"sources": ["https://drive.google.com/drive/folders/…"], "games": []}
   ```
   Sau đó chỉ cần bỏ file game vào thư mục là game tự hiện. Mỗi file .zip/.7z/.rar là một game; tên, phiên bản lấy từ tên file (`Ten_Game-renpy-v1.2.zip` → "Ten Game", bản 1.2, Ren'Py); ảnh .jpg/.png cùng tên là ảnh bìa (thư mục chỉ có 1 game thì ảnh duy nhất là ảnh bìa); có "18+" trong tên là game người lớn. Thư mục con không được đọc.
2. **GitHub Releases** của repo này: tạo release, upload game + ảnh bìa. Release chỉ có 1 game thì tên và ghi chú release là tên và mô tả.
3. **Tự viết** trong `"games"` của `catalog.json`:

```json
{"id": "ten-game", "title": "Tên game", "engine": "Ren'Py", "version": "1.0",
 "cover": "https://…/cover.jpg", "url": "https://…", "description": "Mô tả ngắn", "tags": ["Việt hóa"], "adult": false}
```

`url` / `cover` nhận link tải thẳng hoặc link chia sẻ Google Drive, Mediafire, Pixeldrain, OneDrive, Dropbox (app tự bỏ qua trang xác nhận). Mega chưa hỗ trợ. Chỉ đưa game bạn có quyền chia sẻ.
