import 'package:flutter/material.dart';
import 'package:pocki/l10n/app_localizations.dart';

import '../../app/widgets/pocki_widgets.dart';
import '../../app/theme/tokens.dart';

class TeachPage extends StatelessWidget {
  const TeachPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n?.tab_teach ?? 'Teach')),
      body: Padding(
        padding: const EdgeInsets.all(PockiSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Skill Capsules',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: PockiSpacing.md),
            Expanded(
              child: ListView.separated(
                itemCount: 3,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: PockiSpacing.md),
                itemBuilder: (context, index) {
                  return PkCard(
                    title: 'Lesson ',
                    subtitle:
                        'Teach Pocki a new trick using collectible prompts.',
                    leading: CircleAvatar(child: Text('')),
                    trailing: IconButton(
                      icon: const Icon(Icons.play_arrow),
                      onPressed: () {},
                    ),
                    onTap: () {},
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
