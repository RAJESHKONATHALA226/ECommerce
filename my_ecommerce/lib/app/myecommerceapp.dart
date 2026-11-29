import 'package:flutter/widgets.dart';

import '../app.dart';
import '../state/app_state.dart';

class MYEcommerceApp extends StatelessWidget {
  const MYEcommerceApp({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) => MYEcommerceApp(state: state);
}
