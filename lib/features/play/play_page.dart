import 'package:flutter/material.dart';
import 'package:pocki/l10n/app_localizations.dart';

import '../../app/widgets/pocki_widgets.dart';
import '../../app/theme/tokens.dart';

class PlayPage extends StatelessWidget {
  const PlayPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n?.tab_play ?? 'Play')),
      body: const Center(
        child: PkEmptyState(
          title: 'Mini-quest coming soon',
          description:
              'Pocki is crafting a new badge hunt. Check back after your next adventure!',
          illustrationSlot: const Icon(
            Icons.explore,
            size: 120,
            color: PockiColors.secondary,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.auto_awesome),
      ),
    );
  }
}
