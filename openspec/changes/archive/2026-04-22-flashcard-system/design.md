## Context

Dự án Aura English cần một tính năng cốt lõi để người dùng học từ vựng. Hiện tại chưa có hệ thống Flashcard hay nhắc nhở nào.

## Goals / Non-Goals

**Goals:**
- Thiết kế Model `Flashcard` linh hoạt.
- Xây dựng UI Flip Card với hiệu ứng 3D mượt mà.
- Tích hợp âm thanh vào quy trình học.
- Thiết lập hệ thống Reminder cơ bản.

**Non-Goals:**
- Chưa triển khai đồng bộ hóa Cloud (Firebase/Supabase) trong giai đoạn này.
- Chưa triển khai hệ thống học lặp lại ngắt quãng (Spaced Repetition) phức tạp.

## Decisions

- **Data Layer:** Sử dụng Clean Architecture. Tạo `FlashcardModel` trong tầng Data và `Flashcard` entity trong tầng Domain. Sử dụng một repository đơn giản để quản lý danh sách thẻ.
- **UI Component:** 
    - Sử dụng `Transform` và `GestureDetector` để tạo hiệu ứng lật thẻ 3D.
    - Áp dụng `BackdropFilter` kết hợp với `BoxDecoration` (gradient mờ) để tạo phong cách Glassmorphism.
    - Sử dụng `Google Fonts` (ví dụ: 'Outfit' hoặc 'Inter') để tăng tính thẩm mỹ.
- **Audio:** Sử dụng package `audioplayers` để phát âm thanh từ tài sản cục bộ hoặc URL.
- **Reminder:** 
    - Sử dụng `flutter_local_notifications` để hiển thị thông báo.
    - Sử dụng `timezone` package để xử lý lịch hẹn giờ chính xác.

## Risks / Trade-offs

- **Audio Latency:** Việc tải âm thanh từ URL có thể gây trễ. Giải pháp: Cache âm thanh hoặc sử dụng tệp cục bộ cho bản thử nghiệm.
- **Background Execution:** Hệ thống Reminder trên Android/iOS có thể bị hạn chế bởi hệ điều hành. Cần cấu hình đúng quyền hạn (permissions).
