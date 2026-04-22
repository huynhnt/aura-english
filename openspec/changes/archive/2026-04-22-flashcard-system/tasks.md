## 1. Cấu hình Môi trường và Package

- [x] 1.1 Thêm các package cần thiết: `audioplayers`, `flutter_local_notifications`, `timezone`, `google_fonts` vào `pubspec.yaml`.
- [x] 1.2 Cấu hình quyền hạn (Permissions) cho Notifications trên Android và iOS.
- [x] 1.3 Khởi tạo `NotificationService` và cấu hình múi giờ (Timezone).

## 2. Thiết kế Dữ liệu (Layer Data & Domain)

- [x] 2.1 Tạo thực thể `Flashcard` trong `lib/domain/entities/flashcard.dart`.
- [x] 2.2 Tạo `FlashcardModel` và Mock Data trong `lib/data/models/flashcard_model.dart`.
- [x] 2.3 Viết repository đơn giản để lấy danh sách Flashcard.

## 3. Phát triển UI Flashcard Flip Premium

- [x] 3.1 Xây dựng `FlashcardWidget` với hiệu ứng lật thẻ sử dụng `AnimatedSwitcher` hoặc `Transform`.
- [x] 3.2 Áp dụng phong cách Glassmorphism cho mặt trước và mặt sau của thẻ.
- [x] 3.3 Tích hợp `GoogleFonts` và căn chỉnh layout cho đẹp mắt.

## 4. Tích hợp Âm thanh và Reminder

- [x] 4.1 Xây dựng `AudioService` để quản lý việc phát âm thanh cho từ vựng.
- [x] 4.2 Thiết lập logic tự động phát âm thanh khi lật thẻ hoặc thông báo kích hoạt.
- [x] 4.3 Hoàn thiện logic `NotificationService` để lên lịch nhắc nhở theo giờ định sẵn.

## 5. Kiểm thử và Hoàn thiện

- [x] 5.1 Tạo màn hình demo để kiểm tra toàn bộ luồng: Nhấn nút -> Hẹn giờ -> Nhận thông báo -> Mở app -> Flip Card + Audio.
- [x] 5.2 Tinh chỉnh hiệu ứng animation và giao diện để đạt mức "Premium".
