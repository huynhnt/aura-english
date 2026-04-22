# flashcard-ui Specification

## Purpose
TBD - created by archiving change flashcard-system. Update Purpose after archive.
## Requirements
### Requirement: Hiệu ứng Flip Card
Hệ thống PHẢI (MUST) cung cấp hiệu ứng lật thẻ (Flip Animation) mượt mà khi người dùng nhấn vào thẻ Flashcard để chuyển đổi giữa mặt trước (Vocabulary) và mặt sau (Definition).

#### Scenario: Lật thẻ thành công
- **WHEN** người dùng chạm vào thẻ đang hiển thị mặt trước
- **THEN** thẻ thực hiện hiệu ứng quay 180 độ theo trục dọc để hiển thị mặt sau

### Requirement: Giao diện Premium (Glassmorphism)
Hệ thống PHẢI (MUST) áp dụng phong cách thiết kế Glassmorphism cho thẻ Flashcard, bao gồm độ mờ (opacity), hiệu ứng mờ nền (blur) và viền mỏng tinh tế.

#### Scenario: Hiển thị thẻ với phong cách Glassmorphism
- **WHEN** màn hình Flashcard được tải
- **THEN** thẻ Flashcard hiển thị với hiệu ứng kính mờ và đổ bóng premium

