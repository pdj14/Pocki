import 'package:flutter/material.dart';
import 'package:pocki/l10n/app_localizations.dart';

import '../../app/widgets/pocki_widgets.dart';
import '../../app/theme/tokens.dart';

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n?.tab_chat ?? 'Chat')),
      body: ListView(
        padding: const EdgeInsets.all(PockiSpacing.lg),
        children: [
          PkCard(
            title: 'Forest Whisper',
            subtitle: 'Pocki is ready to chat about today\'s mini-quests.',
            leading: CircleAvatar(child: Icon(Icons.chat_bubble)),
            trailing: Icon(Icons.chevron_right),
          ),
          SizedBox(height: PockiSpacing.lg),
          PkBadge(label: 'Buddy Level 3', tone: PkBadgeTone.secondary),
          SizedBox(height: PockiSpacing.lg),
          PkProgress.linear(value: 0.4),
        ],
      ),
    );
  }
}
