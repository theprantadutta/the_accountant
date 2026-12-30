/// Proves that receipt scanning works in an iOS build: draws a receipt and
/// reads it back with the app's own OcrService. Never shipped.
///
///     flutter run -t tool/checks/ocr.dart -d "iPhone 17 Pro"
///
/// It prints "OCR CHECK: ..." and shows the same words. ML Kit's models are not
/// part of its Swift package: they are copied in from ios/Runner/MLKit. Without
/// them, scanning finds nothing, or the app stops here.
library;

import 'dart:io';
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';
import 'package:the_accountant/core/services/native_splash.dart';
import 'package:the_accountant/features/ai/services/ocr_service.dart';

Future<File> _receipt() async {
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder)
    ..drawRect(
      const Rect.fromLTWH(0, 0, 900, 700),
      Paint()..color = const Color(0xFFFFFFFF),
    );
  TextPainter(
      text: const TextSpan(
        text: 'CORNER MARKET\nMilk 3.50\nBread 2.25\nTOTAL 5.75',
        style: TextStyle(color: Color(0xFF000000), fontSize: 84, height: 1.6),
      ),
      textDirection: TextDirection.ltr,
    )
    ..layout()
    ..paint(canvas, const Offset(50, 40));
  final image = await recorder.endRecording().toImage(900, 700);
  final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
  final file = File('${Directory.systemTemp.path}/receipt.png');
  return file.writeAsBytes(bytes!.buffer.asUint8List());
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final said = ValueNotifier('OCR CHECK: running');
  NativeSplash.start();
  runApp(
    MaterialApp(
      home: Scaffold(
        body: Center(
          child: ValueListenableBuilder(
            valueListenable: said,
            builder: (_, text, _) =>
                Text(text, style: const TextStyle(fontSize: 22)),
          ),
        ),
      ),
    ),
  );
  await NativeSplash.leave();
  final receipt = await _receipt();
  final scanner = OcrService();
  final text = await scanner.processImage(receipt) ?? '';
  final labels = await scanner.labelImage(receipt);
  final barcodes = await scanner.scanBarcodes(receipt);
  final works = text.contains('TOTAL') && text.contains('5.75');
  said.value =
      'OCR CHECK: ${works ? 'PASS' : 'FAIL'}\n'
      'text: ${text.replaceAll('\n', ' | ')}\n'
      'labels: ${labels?.length} barcodes: ${barcodes?.length} (null = broken)';
  debugPrint(said.value);
}
