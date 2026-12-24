import 'package:material_ui/material_ui.dart';
import 'package:qrqore/views/add_barcode_content.dart';

class SelectBarcodeOption extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Create Qr Code"),
        backgroundColor: Theme.of(context).colorScheme.surface,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemBuilder: (context, index) {
                  final option = _options[index];
                  return _buildCard(
                    type: option.type,
                    icon: option.icon,
                    text: option.title,
                    option: option,
                    context: context,
                  );
                },
                itemCount: _options.length,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCard({
    required BuildContext context,
    required QrContentType type,
    required IconData icon,
    required String text,
    required QrOption option,
  }) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      clipBehavior: .antiAlias,
      color: colors.surfaceContainerHigh,
      elevation: 0,
      child: Column(
        children: [
          ListTile(
            leading: Icon(icon),
            title: Text(text),
            trailing: const Icon(Icons.chevron_right, size: 18),

            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => AddBarcodeContent(
                    type: type,
                    title: text,
                    option: option,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

// Card(
//             elevation: 0,
//             color: colors.surfaceContainerLow,
//             child: Column(
//               children: [
//                 ListTile(
//                   leading: const Icon(Icons.description_outlined),
//                   title: const Text('Licenses'),
//                   trailing: const Icon(Icons.chevron_right, size: 18),
//                   onTap: () => showLicensePage(context: context),
//                 ),
//               ],
//             ),
//           ),

List<QrOption> _options = [
  QrOption(title: 'Website', icon: Icons.language, type: QrContentType.website),
  QrOption(title: 'Text', icon: Icons.text_fields, type: QrContentType.text),
  QrOption(title: 'Wi-Fi', icon: Icons.wifi, type: QrContentType.wifi),
  QrOption(title: 'Phone', icon: Icons.phone, type: QrContentType.phone),
  QrOption(
    title: 'Email',
    icon: Icons.email_outlined,
    type: QrContentType.email,
  ),
  QrOption(title: 'SMS', icon: Icons.sms_outlined, type: QrContentType.sms),
  QrOption(
    title: 'Contact',
    icon: Icons.person_outline,
    type: QrContentType.contact,
  ),
  QrOption(
    title: 'Location',
    icon: Icons.location_on_outlined,
    type: QrContentType.location,
  ),
];

class QrOption {
  final String title;
  final IconData icon;
  final QrContentType type;

  new({required this.title, required this.icon, required this.type});
}

enum QrContentType { website, text, wifi, phone, email, sms, contact, location }
