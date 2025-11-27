# README – Lab Exercises Flutter

## Sinh viên
- Họ tên: Nguyễn Thị Thu
- MSSV: 2224801030175
- Bài nộp: Lab – Multiple Exercises

# Nội dung project

Project gồm 5 bài tập, mỗi bài là một screen trong thư mục:

```
lib/screens/
```

Màn hình chính là menu chọn bài.

# 1 Bài 1 – ListView Contacts

- Danh sách cuộn được
- Avatar dạng CircleAvatar
- Dữ liệu mẫu

File:
`lib/screens/list_view_exercise.dart`

# 2 Bài 2 – GridView Exercise

Section 1: GridView.count  
Section 2: GridView.extent  
Container bo góc, icon và label

File:
`lib/screens/grid_view_exercise.dart`

# 3 Bài 3 – Shared Preferences

- Nhập tên
- Lưu, hiển thị, xoá dữ liệu
- Lưu thời gian lưu gần nhất

File:
`lib/screens/shared_prefs_exercise.dart`

# 4 Bài 4 – Asynchronous Programming

- Hiển thị Loading 3 giây
- Dùng Future.delayed

File:
`lib/screens/async_exercise.dart`

# 5 Bài 5 – Isolate Factorial

- Nhập n
- Tính factorial bằng isolate (compute)
- Loading trong quá trình xử lý
- Hiển thị số chữ số của n!
- Giới hạn n = 30000

File:
`lib/screens/isolate_factorial_screen.dart`

# Isolate Console App

Bài này là ứng dụng Dart console dùng isolate.

Worker isolate:
- Sinh số ngẫu nhiên mỗi giây
- Gửi về main isolate
- Khi nhận lệnh dừng thì thoát bằng Isolate.exit()

Main isolate:
- Nhận các số từ worker
- Cộng dồn
- Khi tổng vượt 100 sẽ gửi lệnh dừng cho worker

Cách chạy:
1. Tạo project Dart console  
2. Đặt file vào thư mục bin  
3. Chạy lệnh:
```
dart run
```

File:
`isolate_console.dart`

# Cách chạy project Flutter

```
flutter pub get
flutter run
```
