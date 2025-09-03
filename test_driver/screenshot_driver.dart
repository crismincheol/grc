import 'dart:developer';
import 'dart:io';

import 'package:integration_test/integration_test_driver_extended.dart';

Future<void> screenshot(String device) async {
  try {
    await integrationDriver(
      onScreenshot: (
        String screenshotName,
        List<int> screenshotBytes, [
        Map<String, Object?>? args,
      ]) async {
        final File image = await File('screenshots/$device/$screenshotName.png')
            .create(recursive: true);
        image.writeAsBytesSync(screenshotBytes);
        return true;
      },
    );
  } catch (e) {
    log('--> Error occured: $e');
  }
}
