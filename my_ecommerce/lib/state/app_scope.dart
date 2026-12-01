
import 'package:flutter/widgets.dart';
import 'app_state.dart';

// AppScope shares AppState with other screens.
class AppScope extends InheritedNotifier<AppState> {

  const AppScope({
    super.key,
    required AppState state,
    required super.child,
  }) : super(notifier: state);

  // Get AppState from the nearest AppScope.
  static AppState of(BuildContext context) {

    final scope =
        context.dependOnInheritedWidgetOfExactType<AppScope>();

    assert(scope != null, 'No AppScope found in context');

    return scope!.notifier!;
  }
}
