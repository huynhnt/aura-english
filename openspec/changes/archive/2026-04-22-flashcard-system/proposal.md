## Why

Người dùng cần một phương pháp học từ vựng hiệu quả, sinh động và có tính gợi nhắc. Việc thiết kế hệ thống Flashcard với giao diện lật thẻ (flip card) và hệ thống nhắc nhở kèm âm thanh sẽ giúp tối ưu hóa việc ghi nhớ và duy trì thói quen học tập hàng ngày.

## What Changes

- Thiết kế cấu trúc dữ liệu Flashcard tích hợp từ vựng, định nghĩa và âm thanh.
- Xây dựng giao diện học Flashcard với hiệu ứng lật thẻ (flip) phong cách premium.
- Cấu hình hệ thống thông báo/nhắc nhở (Reminder/Timer) tự động kích hoạt Flashcard và phát âm thanh.

## Capabilities

### New Capabilities
- `flashcard-data`: Định nghĩa cấu trúc dữ liệu và quản lý dữ liệu cho thẻ Flashcard (Vocabulary, Meaning, Audio).
- `flashcard-ui`: Xây dựng màn hình lật thẻ Flashcard với trải nghiệm người dùng cao cấp (Flip animation, Glassmorphism).
- `flashcard-reminder`: Phát triển hệ thống hẹn giờ để hiển thị Flashcard và phát âm thanh mẫu định kỳ.

### Modified Capabilities
<!-- No modified capabilities -->

## Impact

- Thêm gói phụ thuộc phục vụ âm thanh (`audioplayers` hoặc tương đương) và thông báo local (`flutter_local_notifications`).
- Ảnh hưởng đến lớp Data và Domain khi định nghĩa thực thể Flashcard.
- Thêm màn hình mới vào hệ thống điều hướng của ứng dụng.
