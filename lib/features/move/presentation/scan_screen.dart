/// Offline-QR-Scanner (mobile_scanner, keine Cloud): Ein gültiger
/// UT1-Code öffnet den Karton direkt. Die Suche läuft global über den
/// UNIQUE-Index auf boxes.qr_payload — der Karton wird sofort gefunden,
/// auch ohne vorherige Umzugsauswahl, und in seinem eigenen Umzug
/// geöffnet. Fremde QR-Codes werden nur als Text angezeigt und niemals
/// ausgeführt (Spezifikation §6.2/§11.2/§18.4).
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../app/l10n_ext.dart';
import '../../../app/providers.dart';
import '../../../app/widgets.dart';
import '../../../core/utils/qr_payload.dart';

class ScanScreen extends ConsumerStatefulWidget {
  const ScanScreen({super.key, required this.moveId});

  final String moveId;

  @override
  ConsumerState<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends ConsumerState<ScanScreen> {
  final MobileScannerController _controller = MobileScannerController(
    detectionSpeed: DetectionSpeed.noDuplicates,
    facing: CameraFacing.back,
  );
  bool _handling = false;
  String? _foreignCode;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _onDetect(BarcodeCapture capture) async {
    if (_handling) return;
    final raw = capture.barcodes.firstOrNull?.rawValue;
    if (raw == null) return;
    _handling = true;
    final parsed = parseBoxQrPayload(raw);
    if (parsed == null) {
      setState(() => _foreignCode = raw);
      _handling = false;
      return;
    }
    final dao = ref.read(moveDaoProvider);
    // Globaler Lookup über den UNIQUE-Index auf qr_payload: kein
    // vorher ausgewählter Umzug nötig; geöffnet wird der Karton in
    // dem Umzug, zu dem er gehört.
    final box = await dao.getBoxByQrPayload(raw.trim());
    if (!mounted) return;
    if (box == null) {
      showMessage(context, context.l10n.scanBoxNotFound(parsed.boxNumber));
      _handling = false;
      return;
    }
    await _controller.stop();
    if (mounted) {
      context.go('/move/${box.moveId}/boxes/${box.id}');
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.scanTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.flashlight_on_outlined),
            tooltip: l10n.scanTorchTooltip,
            onPressed: () => _controller.toggleTorch(),
          ),
        ],
      ),
      body: Stack(
        children: [
          MobileScanner(controller: _controller, onDetect: _onDetect),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    _foreignCode == null
                        ? l10n.scanHint
                        : l10n.scanForeignCode(_foreignCode!),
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
