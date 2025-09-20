import 'package:flutter/material.dart';
import 'package:pocki/l10n/app_localizations.dart';

import '../../app/widgets/pocki_widgets.dart';
import '../../app/theme/tokens.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n?.tab_settings ?? 'Settings')),
      body: ListView(
        padding: const EdgeInsets.all(PockiSpacing.lg),
        children: [
          SwitchListTile.adaptive(
            title: const Text('Adventure notifications'),
            value: true,
            onChanged: (_) {},
            secondary: const Icon(Icons.notifications_active_outlined),
          ),
          const Divider(),
          PkCard(
            title: 'Language',
            subtitle: '?쒓뎅??/ English',
            leading: const Icon(Icons.language),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
          const SizedBox(height: PockiSpacing.lg),
          const PkBadge(label: 'Beta Trainer', tone: PkBadgeTone.primary),
        ],
      ),
    );
  }
}
