// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Nexus';

  @override
  String get homeHeadline => 'A social network for Myanmar';

  @override
  String get homeFlavorLabel => 'Environment';

  @override
  String get homeApiLabel => 'Server';

  @override
  String get loginTitle => 'Sign in';

  @override
  String get loginComingSoon => 'Sign-in lands soon';

  @override
  String get tagline => 'Connect, calmly';
}
