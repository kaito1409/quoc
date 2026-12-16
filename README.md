# 🎵 Spotify Alarm Clock cho Windows

Phần mềm đồng hồ báo thức giao diện hiện đại (Dark Mode phong cách Spotify) dành cho Windows, sử dụng bài hát, playlist hoặc album trên ứng dụng **Spotify Desktop** làm nhạc báo thức — hỗ trợ cả tài khoản **Spotify Free** lẫn **Premium**, không cần cấu hình API phức tạp.

## ✨ Tính năng nổi bật

- **Phát nhạc trực tiếp từ ứng dụng Spotify Windows** (hỗ trợ cả bản Microsoft Store và bản cài đặt truyền thống): dán link bài hát, playlist, album, podcast hoặc URI `spotify:...`.
- **Tự động lấy tên bài hát/playlist** và hỗ trợ nút **Phát thử ngay** trước khi lưu.
- **Chuông dự phòng offline thông minh**: nếu máy mất mạng, Spotify chưa đăng nhập hoặc không tự phát sau thời gian chờ, phần mềm tự động chuyển sang chuông hòa âm dự phòng (hoặc file `.wav` do bạn tự chọn).
- **Tự mở tiếng & tăng dần âm lượng Windows (Fade-in)**: tự động bỏ tắt tiếng (unmute) loa hệ thống và phiên Spotify, tăng dần âm lượng từ mức nhỏ lên mức mong muốn.
- **Báo lại (Snooze) & lặp lại theo các ngày trong tuần**: hỗ trợ báo thức một lần, ngày thường (T2–T6), cuối tuần, hằng ngày hoặc chọn từng thứ.
- **Chạy ngầm ở khay hệ thống (System Tray) & tự khởi động cùng Windows**: đóng cửa sổ vẫn chạy ngầm không bỏ lỡ báo thức; có tùy chọn bật khởi động cùng Windows trong Cài đặt.
- **Đóng gói 1 click thành file `.exe`** chạy độc lập.

## 🚀 Cách chạy nhanh

1. Nhấp đúp vào **`run.bat`** để khởi chạy ứng dụng (không hiện cửa sổ dòng lệnh).
2. Hoặc chạy bằng terminal:
   ```powershell
   .\.venv\Scripts\python.exe main.py
   ```

## 📦 Đóng gói thành file `.exe` độc lập

Nhấp đúp vào **`build_exe.bat`**. File thành phẩm sẽ nằm tại:
`dist\SpotifyAlarmClock.exe`

## 💡 Lưu ý để báo thức luôn kêu chính xác

- Hãy mở ứng dụng **Spotify** trên Windows và **đăng nhập sẵn tài khoản** trước.
- Nếu đặt báo thức qua đêm, lưu ý Windows đang ở chế độ **Sleep/Hibernate** sẽ không chạy phần mềm — bạn nên giữ máy thức (hoặc tắt Sleep khi cắm sạc trong *Power & battery settings*).
- Dữ liệu báo thức và cài đặt được lưu tự động tại `%APPDATA%\SpotifyAlarmClock`.
