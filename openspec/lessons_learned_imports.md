# Bài học rút kinh nghiệm: Flutter Import Path

## Bối cảnh
Trong cấu trúc Clean Architecture của dự án Aura English (và dự án CryptoPulse trước đó), các thư mục feature nằm sâu trong `lib/features/<feature_name>/...`.

## Lỗi thường gặp
- Sử dụng dynamic relative path như `../../../core/...` dễ bị tính toán sai cấp thư mục.
- Gây ra lỗi: `The system cannot find the path specified`.

## Giải pháp bắt buộc (MANDATORY)
1. **LUÔN LUÔN** sử dụng **Package Import** cho các thư mục `core` và giữa các `features`.
   - Ví dụ: `import 'package:aura_english/core/constants/app_colors.dart';`
2. Chỉ sử dụng relative path cho các file **cùng nằm trong một thư mục**.
3. Trước khi đề xuất code, phải kiểm tra kỹ file `pubspec.yaml` để xác định chính xác `name` của package.

## Bổ sung: Lỗi Cú pháp dây chuyền (Chain Reaction Errors)
- **Vấn đề**: Một lỗi cú pháp nhỏ (ví dụ: nhầm `);` thay vì `};`) trong file Model/Data có thể khiến trình biên dịch "mù" hoàn toàn file đó.
- **Hệ quả**: Các file UI import Model này sẽ báo lỗi `The getter '<variable>' isn't defined`, dễ bị chẩn đoán sai là lỗi import.
- **Bài học**: Khi thấy lỗi hàng loạt ở UI sau khi sửa Model, hãy kiểm tra kỹ cú pháp của file Model/Data đầu tiên bằng lệnh `flutter analyze` hoặc `flutter build`.

## Tình trạng
- Đã sửa lỗi trong Flashcard System.
- Đã chuẩn hóa toàn bộ Import sang Package style.
- Cần tuân thủ nghiêm ngặt cho các tính năng tiếp theo.
