import 'package:flutter/material.dart';

import '../core/theme.dart';
import '../screens/home_screen.dart';
import '../state/app_state.dart';

class MYEcommerceApp extends StatefulWidget {
  final AppState state;

  const MYEcommerceApp({super.key, required this.state});

  @override
  State<MYEcommerceApp> createState() => _MYEcommerceAppState();
}

class _MYEcommerceAppState extends State<MYEcommerceApp> {
  @override
  void initState() {
    super.initState();
    widget.state.addListener(_stateChanged);
  }

  @override
  void dispose() {
    widget.state.removeListener(_stateChanged);
    super.dispose();
  }

  void _stateChanged() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MYEcommerce',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: HomeScreen(state: widget.state),
    );
  }
}
