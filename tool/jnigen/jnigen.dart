import 'dart:io' show Platform;

import 'package:jnigen/jnigen.dart';

void main(List<String> args) async {
  // 脚本位于 tool/jnigen/ 子目录，向上两级才是项目根目录。
  final packageRoot = Platform.script.resolve('../../');
  final generator = JniGenerator(
    input: Input(
      sourcePath: [packageRoot.resolve('android/app/src/main/java')],
      classes: [
        'com.example.piliplus.AndroidHelper',
        'java.lang.Runnable',
      ],
      androidSdk: AndroidSdk(
        addGradleDeps: true,
        androidExample: packageRoot,
      ),
    ),
    output: Output(
      dart: DartOutput(
        path: packageRoot.resolve('lib/utils/android/bindings.g.dart'),
        structure: .singleFile,
      ),
    ),
  );
  await generator.generate();
}
