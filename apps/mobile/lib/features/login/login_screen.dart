import 'package:material_ui/material_ui.dart';

import '../../l10n/gen/app_localizations.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.loginTitle)),
      body: Center(
        child: Text(
          l10n.loginComingSoon,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      ),
    );
  }
}
