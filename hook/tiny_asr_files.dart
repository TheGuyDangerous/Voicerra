import 'package:code_assets/code_assets.dart';

const Map<String, String> tinyAsrFiles = {
  'android-arm64.so':
      '0332c9db5c302d59859bbe4f6d1b8c20e88f60207027f9cd5fe496c94662c178',
  'android-x64.so':
      '84c17073aecb20e802acd294bba7875abf2aef1bea55009167c394a0e4c0776b',
  'ios-arm64.dylib':
      '1ec992ba83fd8af70c34ac32f1dbc7120b21b3c7509121a178809531e46f173f',
  'ios-simulator-arm64.dylib':
      '4308ba358ed99e87f8659c5506228c6f6065e5546bb2303d9cc83cdfb3a7e66f',
  'linux-x64.so':
      '731cfb0b025c75143c80237fb017b8a72e4dc0bc7f730444daeeaacc1f80c295',
  'macos-arm64.dylib':
      '86b60f15a269ab3960ca9c14d77618f5de82eb4425469bc107fd2b568e112f90',
};

String? tinyAsrFile(CodeConfig config) {
  final processor = config.targetArchitecture.name;
  return switch (config.targetOS) {
    OS.android => 'android-$processor.so',
    OS.linux => 'linux-$processor.so',
    OS.macOS => 'macos-$processor.dylib',
    OS.iOS when config.iOS.targetSdk == IOSSdk.iPhoneSimulator =>
      'ios-simulator-$processor.dylib',
    OS.iOS => 'ios-$processor.dylib',
    _ => null,
  };
}
