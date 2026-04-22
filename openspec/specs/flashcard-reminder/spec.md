# flashcard-reminder Specification

## Purpose
TBD - created by archiving change flashcard-system. Update Purpose after archive.
## Requirements
### Requirement: Hệ thống Hẹn giờ (Reminder)
Hệ thống PHẢI (MUST) cho phép người dùng thiết lập thời gian nhắc nhở học tập. Khi đến giờ, hệ thống PHẢI (MUST) gửi thông báo đẩy (Local Notification) cho người dùng.

#### Scenario: Kích hoạt nhắc nhở đúng giờ
- **WHEN** thời gian hiện tại trùng với thời gian đã hẹn
- **THEN** hệ thống hiển thị thông báo học tập trên thanh trạng thái

### Requirement: Phát âm thanh khi Reminder kích hoạt
Hệ thống PHẢI (MUST) tự động phát âm thanh mẫu của một Flashcard bất kỳ (hoặc thẻ được chỉ định) khi người dùng mở ứng dụng từ thông báo nhắc nhở.

#### Scenario: Tự động phát âm thanh từ thông báo
- **WHEN** người dùng nhấn vào thông báo nhắc nhở để mở ứng dụng
- **THEN** ứng dụng mở màn hình Flashcard và tự động phát âm thanh của thẻ đó

