# Pri Player — bản phát hành

App Android chơi game PC dạng visual novel / RPG ngay trên điện thoại:
RPG Maker MV/MZ, Ren'Py 7/8, TyranoScript, KiriKiri, HTML5, Unity WebGL và Unity bản Windows.

## Tải về
Vào mục **[Releases](../../releases)**, tải file `PriPlayer.apk` của bản mới nhất rồi cài.
Đã cài rồi thì app tự báo khi có bản mới (Cài đặt › Kiểm tra cập nhật).

Yêu cầu: Android 8 trở lên, máy 64-bit (arm64).

## Mã nguồn bên thứ ba
Phần chạy game Windows trong app là **Winlator 10.1.0** của brunodev85
(https://github.com/brunodev85/winlator), giấy phép **LGPL-2.1**, có sửa đổi.
Mã nguồn các sửa đổi nằm trong thư mục [`runtime/`](runtime/) (bản vá `pri.patch`, script `prepare.sh`,
mô tả chi tiết trong `runtime/README.md`).
Wine, Box64, Mesa, DXVK và các thành phần đi kèm giữ giấy phép riêng của chúng.
Các bộ chạy Ren'Py (renpy.org) và KiriKiri SDL2 (krkrsdl2.github.io) được app tải từ trang chính thức khi cần.
