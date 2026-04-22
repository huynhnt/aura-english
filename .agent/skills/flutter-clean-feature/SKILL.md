---
name: flutter-clean-feature
description: Tự động khởi tạo cấu trúc thư mục và các file mẫu cho một tính năng mới theo chuẩn Clean Architecture trong Flutter.
---

# Flutter Clean Feature Skill (Base Version)

Sử dụng skill này khi bạn bắt đầu xây dựng một tính năng (feature) mới cho ứng dụng bất kỳ từ bản Base này.

## Cấu trúc thư mục mục tiêu
Mỗi tính năng mới sẽ được tạo tại `lib/features/<feature_name>/` với cấu trúc:
- `data/`: Chứa các Model và Repository implementation.
- `domain/`: Chứa các Entity và Repository interface.
- `presentation/`:
    - `screens/`: Các màn hình chính.
    - `widgets/`: Các UI components.
    - `providers/`: Riverpod providers.

## Tiêu chuẩn AI (Hướng dẫn cho AI Agent)
- Sử dụng `package:aura_english/core/constants/app_colors.dart` cho màu sắc.
- Bọc widget bằng `FadeInSlide` từ `package:aura_english/core/util/animations.dart`.
- Luôn sử dụng Riverpod `ConsumerWidget`.
