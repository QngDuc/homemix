# HomeMix

[![Flutter](https://img.shields.io/badge/Flutter-02569B?style=flat-square&logo=flutter&logoColor=white)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat-square&logo=dart&logoColor=white)](https://dart.dev/)
[![Firebase](https://img.shields.io/badge/Firebase-DD2C00?style=flat-square&logo=firebase&logoColor=white)](https://firebase.google.com/)
[![Riverpod](https://img.shields.io/badge/Riverpod-14499E?style=flat-square)](https://pub.dev/packages/flutter_riverpod)
[![GoRouter](https://img.shields.io/badge/GoRouter-046C4E?style=flat-square)](https://pub.dev/packages/go_router)

HomeMix là ứng dụng Flutter giúp bạn tìm công thức đồ uống, tận dụng nguyên liệu có sẵn và học pha chế tại nhà.

## Tính năng

- **Tài khoản** – Đăng ký, đăng nhập bằng email và mật khẩu, đặt lại mật khẩu qua email.
- **Khám phá** – Tìm kiếm công thức, duyệt theo nhóm đồ uống, xem nguyên liệu và lưu món yêu thích.
- **Tủ nguyên liệu** – Thêm, sửa, xóa và lọc nguyên liệu, theo dõi hạn sử dụng.
- **Pha ngay** – Xem món có thể pha với nguyên liệu trong tủ, nguyên liệu còn thiếu và lựa chọn thay thế nếu có.
- **Học pha chế** – Duyệt khóa học, mở bài học và theo dõi tiến độ.
- **Thực hành và nhật ký** – Pha theo hướng dẫn từng bước với bộ hẹn giờ, lưu ghi chú và đánh giá đồ uống.

[Thiết kế giao diện trên Figma](https://www.figma.com/design/Yh1LMPyuCKlcdIjpejxv7E/home-mix?node-id=0-1)

## Công nghệ và dữ liệu

| Thành phần | Vai trò |
| --- | --- |
| Flutter và Dart | Giao diện và logic ứng dụng |
| Riverpod và GoRouter | Quản lý trạng thái và điều hướng |
| Firebase Authentication | Quản lý tài khoản qua email và mật khẩu |
| Repository mẫu | Cung cấp công thức, khóa học và nguyên liệu ban đầu. Thay đổi trong tủ được giữ trong phiên chạy hiện tại. |
| SharedPreferences | Lưu tiến độ học, nhật ký và công thức yêu thích trên thiết bị |

Đăng nhập Google hiện là giao diện thử nghiệm. Firestore và Firebase Storage đã được khai báo trong dự án, còn các tính năng hiện tại sử dụng các nguồn dữ liệu trong bảng trên.

## Chạy dự án

### 1. Chuẩn bị môi trường

Cài Git, Flutter SDK có Dart tương thích với ràng buộc `^3.13.4` trong `pubspec.yaml` và công cụ build cho nền tảng muốn chạy. Để chạy trên Android, chuẩn bị Android SDK và một máy ảo hoặc thiết bị thật. Dự án dùng cấu hình Java 17 cho Android.

```sh
git clone https://github.com/QngDuc/homemix.git
cd homemix
flutter doctor
flutter pub get
```

### 2. Thiết lập Firebase

1. Cài Firebase CLI, đăng nhập và chạy FlutterFire CLI từ thư mục chứa `pubspec.yaml`. Chọn dự án Firebase bạn có quyền truy cập và các nền tảng muốn chạy. [Hướng dẫn FlutterFire](https://firebase.google.com/docs/flutter/setup)

   ```sh
   firebase login
   dart pub global activate flutterfire_cli
   dart pub global run flutterfire_cli:flutterfire configure
   ```

2. Trong Firebase Console, mở **Authentication → Sign-in method** và bật **Email/Password**. [Hướng dẫn Firebase Authentication](https://firebase.google.com/docs/auth/flutter/password-auth)
3. Kiểm tra `lib/firebase_options.dart` đã được tạo. Với Android, kiểm tra thêm `android/app/google-services.json`. Nếu cần tải file Android từ Firebase Console, chọn app có package name `com.example.homemix` theo cấu hình hiện tại.

Các file cấu hình Firebase dành cho môi trường local được liệt kê trong [`.gitignore`](.gitignore). Mỗi bản clone cần thiết lập cấu hình riêng trước khi chạy.

### 3. Khởi chạy

```sh
flutter devices
flutter run
```

Nếu có nhiều thiết bị, dùng `flutter run -d <device-id>` với ID từ `flutter devices`. Khi chưa có phiên đăng nhập, ứng dụng mở màn Đăng nhập.

## Cấu trúc thư mục

```text
lib/
├── app/         # Ứng dụng, theme và điều hướng
├── core/        # Widget và tiện ích dùng chung
├── data/        # Repository dữ liệu dùng chung
├── domain/      # Mô hình và hợp đồng repository dùng chung
└── features/    # Giao diện, trạng thái và logic theo từng tính năng
assets/          # Hình ảnh, biểu tượng và font
test/            # Test theo tính năng và cấu hình hỗ trợ
```

## Kiểm tra

```sh
flutter analyze
flutter test
```

Để kiểm tra bố cục các màn hình trên viewport hẹp với chữ phóng lớn, chạy `flutter test test/features/responsive_design_test.dart`.
