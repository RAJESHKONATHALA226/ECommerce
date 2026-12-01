
import 'package:material_ui/material_ui.dart';

import '../core/theme.dart';
import '../l10n/app_strings.dart';
import '../screens/home_screen.dart';
import '../state/app_scope.dart';
import '../state/app_state.dart';

class MYEcommerceApp extends StatelessWidget {
  final AppState state;

  const MYEcommerceApp({
    super.key,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    return AppScope(
      state: state,
      child: MaterialApp(
        title: 'MYEcommerce',
        debugShowCheckedModeBanner: false,
        theme: buildAppTheme(),

        locale: Locale(state.language.code),

        supportedLocales: AppLanguage.values
            .map((language) => Locale(language.code))
            .toList(),

        localizationsDelegates:
            GlobalMaterialLocalizations.delegates,

        home: const HomeScreen(),
      ),
    );
  }
}
