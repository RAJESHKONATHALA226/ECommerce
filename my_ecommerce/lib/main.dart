import 'package:material_ui/material_ui.dart';

import 'app/myecommerceapp.dart';
import 'services/storage_service.dart';
import 'state/app_state.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final state = AppState(await PrefsStorageService.create());
  await state.load();
  runApp(MYEcommerceApp(state: state));
}
