# Giải pháp cho lỗi Build trên Windows

## 🔴 Vấn đề

Khi chạy `flutter run` và sau đó dừng app, bạn gặp lỗi:
```
Unable to delete directory 'build\app\intermediates\aar_metadata_check\debug\checkDebugAarMetadata'
```

## 🔍 Nguyên nhân

Trên Windows, các file trong thư mục `build` thường bị **khóa (locked)** bởi:

1. **Gradle daemon** - Process Gradle chạy nền để tăng tốc build, tiếp tục chạy sau khi bạn dừng app
2. **Android Studio/IDE** - Các IDE có thể giữ file locks để theo dõi thay đổi
3. **Antivirus** - Đang quét các file trong build directory và khóa chúng
4. **Emulator/Device** - Đang kết nối và giữ file locks
5. **Windows File System** - Không cho phép xóa file đang được sử dụng bởi process khác

## ✅ Giải pháp đã áp dụng

### 1. Script tự động dọn dẹp (`clean-build.ps1`)

Script này sẽ:
- ✅ Dừng Gradle daemon
- ✅ Dừng tất cả process Java/Gradle/Dart
- ✅ Xóa build directory với retry logic
- ✅ Chạy `flutter clean`

**Cách sử dụng:**
```powershell
cd frontend
.\clean-build.ps1
```

### 2. Cấu hình Gradle (`android/gradle.properties`)

Đã thêm các cấu hình:
- `org.gradle.daemon.idletimeout=10800000` - Tự động dừng daemon sau 3 giờ không sử dụng
- `org.gradle.parallel=true` - Build song song để tăng tốc
- `org.gradle.caching=true` - Cache build để tăng tốc

## 🚀 Cách sử dụng

### Trước khi build lại:
```powershell
cd frontend
.\clean-build.ps1
flutter run
```

### Nếu script không hoạt động:

1. **Đóng Android Studio/VS Code** hoàn toàn
2. **Đóng emulator** nếu đang chạy
3. **Dừng Gradle daemon thủ công:**
   ```powershell
   cd android
   .\gradlew.bat --stop
   ```
4. **Dừng các process Java:**
   ```powershell
   Get-Process | Where-Object {$_.ProcessName -like "*java*"} | Stop-Process -Force
   ```
5. **Xóa thủ công thư mục build:**
   ```powershell
   Remove-Item -Path "build" -Recurse -Force
   ```

## 🛡️ Phòng tránh

### Thêm vào Windows Defender Exclusion:
1. Mở **Windows Security**
2. **Virus & threat protection** → **Manage settings**
3. **Exclusions** → **Add or remove exclusions**
4. Thêm folder: `C:\dev\project_app_chat_anyone\frontend\build`

### Luôn chạy script trước khi build:
Tạo alias trong PowerShell profile:
```powershell
# Thêm vào $PROFILE
function flutter-clean-run {
    cd frontend
    .\clean-build.ps1
    flutter run
}
```

## 📝 Tại sao lỗi này xảy ra mỗi lần?

1. **Gradle daemon** tiếp tục chạy sau khi bạn dừng app để tăng tốc build lần sau
2. **Windows file system** không cho phép xóa file đang được sử dụng
3. **Build cache** được giữ lại nhưng đôi khi bị corrupt hoặc locked
4. **IDE processes** giữ file locks để theo dõi thay đổi

## 💡 Lưu ý

- Script `clean-build.ps1` đã được test và hoạt động tốt
- Nếu vẫn gặp lỗi, restart máy tính để giải phóng tất cả file locks
- Có thể thêm `.dart_tool` vào exclusion nếu cần

## 🔗 Tài liệu tham khảo

- [Flutter Build Issues on Windows](https://docs.flutter.dev/troubleshooting)
- [Gradle Daemon](https://docs.gradle.org/current/userguide/gradle_daemon.html)

