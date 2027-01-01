<p align="center">
  <a href="https://pub.dev/packages/file_magic_number">
    <img src="https://raw.githubusercontent.com/vicajilau/file_magic_number/main/.github/assets/file_magic_number.png" height="120" alt="File Magic Number Logo">
  </a>
  <h1 align="center">File Magic Number</h1>
</p>

<p align="center">
  <a href="https://pub.dev/packages/file_magic_number">
    <img src="https://img.shields.io/pub/v/file_magic_number?label=pub.dev&labelColor=333940&logo=dart" alt="Pub Version">
  </a>
  <a href="https://github.com/vicajilau/file_magic_number/actions/workflows/dart_analyze_unit_test.yml">
    <img src="https://img.shields.io/github/actions/workflow/status/vicajilau/file_magic_number/dart_analyze_unit_test.yml?branch=main&label=CI&labelColor=333940&logo=github" alt="CI Status">
  </a>
  <a href="https://github.com/vicajilau/file_magic_number/actions/workflows/publish_pub_dev.yml">
    <img src="https://img.shields.io/github/actions/workflow/status/vicajilau/file_magic_number/publish_pub_dev.yml?label=CD&labelColor=333940&logo=github" alt="CD Status">
  </a>
  <a href="https://codecov.io/gh/vicajilau/file_magic_number">
    <img src="https://img.shields.io/codecov/c/github/vicajilau/file_magic_number?logo=codecov&logoColor=fff&labelColor=333940" alt="Code Coverage">
  </a>
</p>

A Flutter package to detect file types based on their content headers (magic numbers) and extensions. Powered by a standard MIME type resolver under the hood, it provides robust, lightweight detection on Flutter for mobile, desktop, and web without requiring native code.

## 🚀 Features
- Detects file types using content headers (magic numbers) and file extensions
- Powered by `MimeTypeResolver` for robust, standard MIME detection
- Support for custom extension registration and custom byte signature overrides
- Reads files cross-platform using `XFile` (`cross_file`)
- Supports Flutter on Android, iOS, macOS, Windows, Linux, and Web
- No native code dependencies
- Easy to extend with custom signatures

## 📌 Installation
Add the dependency to your `pubspec.yaml`:

```yaml
dependencies:
  file_magic_number: latest_version
```

Then for Flutter, run:
```sh
flutter pub get
```

## 🛠️ Usage

### Detect a file type from bytes
We can synchronously detect the file type using the bytes of the file.
```dart
import 'package:file_magic_number/file_magic_number.dart';

void main() {
  final bytes = Uint8List.fromList([0x25, 0x50, 0x44, 0x46]);
  final FileMagicNumberType fileType = FileMagicNumber.detectFileTypeFromBytes(bytes);
  print(fileType);
}
```

### Detect a file type from path or blob
We can asynchronously detect the file type using the path or blob of the file.  
This requires that for Android, iOS, Linux, MacOS, and Windows, we pass the file path.  
In the web version, this parameter must be the blob of the file.

> **Note:** This method may throw a `PathNotFoundException` if the file is not found.  
> It is recommended to handle this exception appropriately as shown in the following example.

```dart
import 'package:file_magic_number/file_magic_number.dart';

void main() async {
  final pathOrBlob = "my_path_or_blob";
  try {
    final FileMagicNumberType fileType = await FileMagicNumber.detectFileTypeFromPathOrBlob(pathOrBlob);
    print(fileType);
  } catch (e) {
    print("The file was not found.");
  }
}
```

### Get Uint8List from path or blob
We can asynchronously get the bytes of the file using the path or blob of the file.  
This requires that for Android, iOS, Linux, MacOS, and Windows, we pass the file path.  
In the web version, this parameter must be the blob of the file.

> **Note:** This method may throw a `PathNotFoundException` if the file is not found.  
> It is recommended to handle this exception appropriately as shown in the following example.

```dart
import 'package:file_magic_number/file_magic_number.dart';

void main() async {
  final pathOrBlob = "my_path_or_blob";
  try {
    final Uint8List bytes = await FileMagicNumber.getBytesFromPathOrBlob(pathOrBlob);
    print(bytes);
  } catch (e) {
    print("The file was not found.");
  }
}
```

### Detect a file type from file_picker
Integrating file_magic_number with [file_picker](https://pub.dev/packages/file_picker) allows you to easily detect the type of a file selected by the user without relying on MIME types.

#### Using bytes
You can use file_picker to open the file dialog and then pass the file's bytes to [FileMagicNumber.detectFileTypeFromBytes](https://github.com/vicajilau/file_magic_number/blob/main/lib/file_magic_number_type.dart) to identify its type.
Here's how you can do it:
```dart
import 'package:file_magic_number/file_magic_number.dart';
import 'package:file_picker/file_picker.dart';

void main() async {
  FilePickerResult? result = await FilePicker.platform.pickFiles(withData: true);

  if (result != null) {
    final FileMagicNumberType fileType = FileMagicNumber.detectFileTypeFromBytes(result.files.single.bytes);
    print(fileType);
  }
}
```

#### Using pathOrBlob
You can use file_picker to open the file dialog and then pass the file's path or blob to [FileMagicNumber.detectFileTypeFromBytes](https://github.com/vicajilau/file_magic_number/blob/main/lib/file_magic_number_type.dart) to identify its type.
Here's how you can do it:

> **Note:** This method may throw a `PathNotFoundException` if the file is not found.  
> It is recommended to handle this exception appropriately as shown in the following example.

```dart
import 'package:file_magic_number/file_magic_number.dart';
import 'package:file_picker/file_picker.dart';

void main() async {
  FilePickerResult? result = await FilePicker.platform.pickFiles();

  if (result != null && result.files.single.path != null) {
    try {
      final FileMagicNumberType fileType = await FileMagicNumber.detectFileTypeFromPathOrBlob(result.files.single.path!);
      print(fileType);
    } catch (e) {
      print("The file was not found.");
    }
  }
}
```

### Dynamically register custom file types
You can dynamically register custom file signatures, extensions, and MIME-to-type mappings at runtime:
```dart
import 'package:file_magic_number/file_magic_number.dart';

void main() {
  FileMagicNumber.registerCustomType(
    extension: 'custom',
    mimeType: 'application/x-custom',
    magicNumber: [0xAA, 0xBB, 0xCC],
    type: FileMagicNumberType.zip, // Optional: maps to an existing enum category
  );
}
```

## 🎯 Supported File Types
| File Type | Magic Number (Hex) / Details |
|-----------|------------------------------|
| ZIP       | 50 4B 03 04                  |
| RAR       | 52 61 72 21 1A 07 00         |
| RAR       | 52 61 72 21 1A 07            |
| 7Z        | 37 7A BC AF 27 1C            |
| GZIP      | 1F 8B                        |
| PDF       | 25 50 44 46                  |
| PNG       | 89 50 4E 47 0D 0A 1A 0A      |
| JPG       | FF D8 FF                     |
| GIF       | 47 49 46 38                  |
| HEIC      | 66 74 79 70 68 65 69 63      |
| TIFF      | 49 49 2A 00 / 4D 4D 00 2A    |
| BMP       | 42 4D                        |
| MP3       | 49 44 33                     |
| WAV       | 52 49 46 46                  |
| OGG       | 4F 67 67 53                  |
| FLAC      | 66 4C 61 43                  |
| MP4       | 66 74 79 70                  |
| ELF       | 7F 45 4C 46                  |
| EXE       | 4D 5A                        |
| TAR       | 75 73 74 61 72               |
| SQLite    | 53 51 4C 69 74 65            |
| DOCX      | 50 4B 03 04 (Zip Container)  |
| XLSX      | 50 4B 03 04 (Zip Container)  |
| PPTX      | 50 4B 03 04 (Zip Container)  |
| HTML      | 3C 21 44 4F / 3C 68 74 6D    |
| JSON      | 7B                           |
| XML       | 3C 3F 78 6D                  |
| CSV       | Comma-separated values       |
| SVG       | 3C 73 76 67 (XML-based)      |
| TXT       | Plain text                   |
| RTF       | 7B 5C 72 74                  |
| EPUB      | 50 4B 03 04 (Zip Container)  |

## 📌 Contributing
Feel free to contribute by adding more file signatures or improving the implementation. Fork the repo and submit a PR!

## 📜 License
This project is licensed under the MIT License.