import 'package:hugeicons_pro/hugeicons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_zxing/flutter_zxing.dart';
import 'package:qrqore/views/about_page.dart';
import 'package:qrqore/views/select_barcode_option.dart';
import 'package:url_launcher/url_launcher.dart' as url_launcher;

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  bool _sheetOpen = false;
  String? _lastValue;

  Future<void> _showWifiSheet({
    required String ssid,
    required String password,
    required String security,
  }) async {
    final key = '$ssid|$password|$security';
    if (_sheetOpen || key == _lastValue || !mounted) return;

    _sheetOpen = true;
    _lastValue = key;

    try {
      await showModalBottomSheet<void>(
        context: context,
        showDragHandle: true,
        builder: (_) => _WifiDetailsSheet(
          ssid: ssid,
          password: password,
          security: security,
        ),
      );
    } finally {
      _sheetOpen = false;
      await Future<void>.delayed(const Duration(seconds: 1));
      if (mounted) _lastValue = null;
    }
  }

  void _handleBarcode(BarcodeCapture capture) {
    final raw = capture.barcode.text;
    if (!raw.startsWith('WIFI:')) return;

    final (ssid, password, security) = _parseWifiString(raw);
    _showWifiSheet(ssid: ssid, password: password, security: security);
  }

  (String, String, String) _parseWifiString(String raw) {
    String readField(String tag) {
      final match = RegExp('(?:^|;)$tag:((?:\\\\;|[^;])*)').firstMatch(raw);
      if (match == null) return '';
      return (match.group(1) ?? '')
          .replaceAll(r'\;', ';')
          .replaceAll(r'\:', ':')
          .replaceAll(r'\\', r'\');
    }

    final ssid = readField('S');
    final password = readField('P');
    final type = readField('T');
    return (ssid, password, type.isEmpty ? 'OPEN' : type);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'QrQore',
          style: TextStyle(fontSize: 25, fontWeight: .bold),
        ),
        actions: [
          IconButton(
            onPressed: () =>
                Navigator.of(context)
                    .push(MaterialPageRoute(builder: (_) => AboutPage())),
            icon: Icon(HugeIconsStroke.informationCircle, fontWeight: .bold),
          ),
          IconButton(
            onPressed: () => Navigator.of(context)
                .push(MaterialPageRoute(builder: (_) => SelectBarcodeOption())),
            icon: Icon(HugeIconsStroke.pencilEdit02, fontWeight: .bold),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Material(
          shape: ContinuousRectangleBorder(
            borderRadius: BorderRadius.circular(80),
          ),
          clipBehavior: Clip.hardEdge,
          child: BarcodeScanner(
            template: ScannerTemplate.content(
              actionsBuilder: (context, result) => [
                if (result.barcode.content.uri case final Uri uri)
                  ScannerAction(
                    label: 'Open',
                    primary: true,
                    onPressed: () => url_launcher.launchUrl(uri),
                  ),
                ...result.defaultActions,
              ],
            ),
            onDetect: _handleBarcode,
          ),
        ),
      ),
    );
  }
}

class _WifiDetailsSheet extends StatefulWidget {
  const _WifiDetailsSheet({
    required this.ssid,
    required this.password,
    required this.security,
  });

  final String ssid;
  final String password;
  final String security;

  @override
  State<_WifiDetailsSheet> createState() => _WifiDetailsSheetState();
}

class _WifiDetailsSheetState extends State<_WifiDetailsSheet> {
  bool _obscure = true;

  Future<void> _copy(String label, String value) async {
    await Clipboard.setData(ClipboardData(text: value));
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('Copied $label')));
  }

  @override
  Widget build(BuildContext context) {
    final hasPassword = widget.password.isNotEmpty;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Wi-Fi Network', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('SSID'),
            subtitle: Text(widget.ssid.isEmpty ? '(empty)' : widget.ssid),
            trailing: IconButton(
              icon: const Icon(Icons.copy),
              onPressed: () => _copy('SSID', widget.ssid),
            ),
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Password'),
            subtitle: Text(
              hasPassword ? (_obscure ? '••••••••' : widget.password) : 'None',
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (hasPassword)
                  IconButton(
                    icon: Icon(
                      _obscure ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: () => setState(() => _obscure = !_obscure),
                  ),
                if (hasPassword)
                  IconButton(
                    icon: const Icon(Icons.copy),
                    onPressed: () => _copy('password', widget.password),
                  ),
              ],
            ),
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Security'),
            subtitle: Text(widget.security),
          ),
        ],
      ),
    );
  }
}
