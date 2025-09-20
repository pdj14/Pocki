// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get app_title => 'Pocki';

  @override
  String get tab_chat => 'Chat';

  @override
  String get tab_teach => 'Teach';

  @override
  String get tab_play => 'Play';

  @override
  String get tab_settings => 'Settings';

  @override
  String get action_start => 'Start';

  @override
  String get action_save => 'Save';

  @override
  String get action_cancel => 'Cancel';

  @override
  String get safety_blocked => 'This may not be safe...';
}
