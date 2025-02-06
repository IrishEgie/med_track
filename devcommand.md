# Dev Commands #
### Run on initial start of the app:
flutter pub get
flutter pub run flutter_launcher_icons

### Run for test:
flutter build apk --debug --obfuscate --split-debug-info=debug-info --split-per-abi

### Run for release:
flutter build apk --release --obfuscate --split-debug-info=debug-info --split-per-abi

### Optional - Dart run
dart fix --apply