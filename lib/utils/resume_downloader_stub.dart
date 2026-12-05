import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

/// Shares/saves the bundled resume PDF via the native platform sheet.
Future<void> downloadResumePdf(String assetPath, String fileName) async {
  final data = await rootBundle.load(assetPath);
  final bytes = data.buffer.asUint8List(
    data.offsetInBytes,
    data.lengthInBytes,
  );
  await SharePlus.instance.share(
    ShareParams(
      files: [
        XFile.fromData(
          bytes,
          mimeType: 'application/pdf',
          name: fileName,
        ),
      ],
      subject: 'Kritik Khodiyar — Resume',
    ),
  );
}
