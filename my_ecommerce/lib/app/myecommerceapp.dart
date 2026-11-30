import 'package:material_ui/material_ui.dart';

import '../core/theme.dart';
import '../l10n/app_strings.dart';
import '../screens/home_screen.dart';
import '../state/app_scope.dart';
import '../state/app_state.dart';

class MYEcommerceApp extends StatelessWidget {
  const MYEcommerceApp({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    return AppScope(
      state: state,
      child: Builder(
        builder: (context) {
          final currentState = AppScope.of(context);

          return MaterialApp(
            title: 'MYEcommerce',
            debugShowCheckedModeBanner: false,
            theme: buildAppTheme(),
            locale: Locale(currentState.language.code),
            supportedLocales: [
              for (final language in AppLanguage.values) Locale(language.code),
            ],
            localizationsDelegates: GlobalMaterialLocalizations.delegates,
            home: const HomeScreen(),
          );
        },
      ),
    );
  }
}
