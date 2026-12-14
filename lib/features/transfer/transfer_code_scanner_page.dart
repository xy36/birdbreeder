import 'package:auto_route/auto_route.dart';
import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/services/transfer/transfer_links.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

/// Scans the QR code of a transfer and returns its code (package 3.7).
///
/// Reads the code itself, `birdbreeder://t/<code>` and the website link;
/// other QR codes are refused with a hint and scanning goes on.
@RoutePage()
class TransferCodeScannerPage extends StatefulWidget {
  /// Creates the page.
  const TransferCodeScannerPage({super.key});

  @override
  State<TransferCodeScannerPage> createState() =>
      _TransferCodeScannerPageState();
}

class _TransferCodeScannerPageState extends State<TransferCodeScannerPage> {
  final _controller = MobileScannerController(
    formats: const [BarcodeFormat.qrCode],
  );
  bool _done = false;
  bool _foreign = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onDetect(BarcodeCapture capture) {
    if (_done) return;
    for (final barcode in capture.barcodes) {
      final code = transferCodeFrom(barcode.rawValue ?? '');
      if (code != null) {
        _done = true;
        context.router.pop(code);
        return;
      }
    }
    if (!_foreign) setState(() => _foreign = true);
  }

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.transfer.scan;
    return Scaffold(
      appBar: AppBar(title: Text(tr.title)),
      body: Stack(
        fit: StackFit.expand,
        children: [
          MobileScanner(
            controller: _controller,
            onDetect: _onDetect,
            errorBuilder: (context, error) => Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(tr.no_camera, textAlign: TextAlign.center),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: SafeArea(
              child: Card(
                margin: const EdgeInsets.all(16),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    _foreign ? tr.not_a_transfer : tr.hint,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
