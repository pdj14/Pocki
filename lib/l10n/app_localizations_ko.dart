// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get app_title => 'Pocki (포키)';

  @override
  String get tab_chat => '채팅';

  @override
  String get tab_teach => '가르치기';

  @override
  String get tab_play => '놀기';

  @override
  String get tab_settings => '설정';

  @override
  String get action_start => '시작하기';

  @override
  String get action_save => '저장';

  @override
  String get action_cancel => '취소';

  @override
  String get safety_blocked => '이 내용은 안전하지 않을 수 있어요…';
}
