import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  // Keep these in sync with pubspec.yaml and your GitHub repository.
  static const String appVersion = '1.0.0';
  static const String buildNumber = '1';

  static const String sourceCodeUrl = 'https://github.com/ashford232/qrqore';
  static const String reportIssueUrl = 'https://wa.me/231880421012/';
  static const String donateUrl = 'https://github.com/ashford232/';

  Future<void> _openLink(String url) async {
    final uri = Uri.parse(url);

    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('About QRQore')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // App information
          Card(
            elevation: 0,
            color: colors.surfaceContainerHigh,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Center(
                    child: Image.asset(
                      "assets/icons/app_icon.png",
                      width: 100,
                      height: 100,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'QRQore',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Your QR code companion.',
                    style: Theme.of(context).textTheme.bodyMedium
                        ?.copyWith(color: colors.onSurfaceVariant),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Version $appVersion ($buildNumber)',
                    style: Theme.of(context).textTheme.labelMedium
                        ?.copyWith(color: colors.onSurfaceVariant),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Support
          Text(
            'SUPPORT',
            style: Theme.of(context).textTheme.labelLarge
                ?.copyWith(color: colors.primary),
          ),
          const SizedBox(height: 8),

          Card(
            elevation: 0,
            color: colors.surfaceContainerLow,
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.bug_report_outlined),
                  title: const Text('Report an issue'),
                  subtitle: const Text('Found a bug? Let us know.'),
                  trailing: const Icon(Icons.open_in_new, size: 18),
                  onTap: () => _openLink(reportIssueUrl),
                ),
                const Divider(height: 1, indent: 56),
                ListTile(
                  leading: const Icon(Icons.favorite_outline),
                  title: const Text('Support QRQore'),
                  subtitle: const Text('Help support future development.'),
                  trailing: const Icon(Icons.open_in_new, size: 18),
                  onTap: () => _openLink(donateUrl),
                ),
                const Divider(height: 1, indent: 56),
                ListTile(
                  leading: const Icon(Icons.code_rounded),
                  title: const Text('Source code'),
                  subtitle: const Text('Explore the project on GitHub.'),
                  trailing: const Icon(Icons.open_in_new, size: 18),
                  onTap: () => _openLink(sourceCodeUrl),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          Card(
            elevation: 0,
            color: colors.surfaceContainerLow,
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.description_outlined),
                  title: const Text('Licenses'),
                  trailing: const Icon(Icons.chevron_right, size: 18),
                  onTap: () => showLicensePage(context: context),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),

          Center(
            child: Text(
              'Made with care by Room06',
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: colors.onSurfaceVariant),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
