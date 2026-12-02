import 'package:flutter/material.dart';

import 'app/myecommerceapp.dart';
import 'services/storage_service.dart';
import 'state/app_state.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final state = AppState(await StorageService.create());
  await state.load();
  runApp(MYEcommerceApp(state: state));
}
