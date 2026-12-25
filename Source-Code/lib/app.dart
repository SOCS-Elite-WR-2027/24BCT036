import 'package:material_ui/material_ui.dart';

import 'core/theme/app_theme.dart';
import 'screens/home_shell.dart';
import 'state/app_controller.dart';
import 'state/app_scope.dart';

class PlaygroundApp extends StatefulWidget {
  const PlaygroundApp({super.key, this.controller});

  /// Optional controller for tests / custom persistence wiring.
  final AppController? controller;

  @override
  State<PlaygroundApp> createState() => _PlaygroundAppState();
}

class _PlaygroundAppState extends State<PlaygroundApp> {
  late final AppController _controller;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? AppController();
    _controller.initialize();
  }

  @override
  Widget build(BuildContext context) {
    return AppScope(
      controller: _controller,
      child: ListenableBuilder(
        listenable: _controller,
        builder: (context, _) => MaterialApp(
          title: 'PlaygroundLens',
          debugShowCheckedModeBanner: false,
          theme: buildLightTheme(),
          darkTheme: buildDarkTheme(),
          themeMode: _controller.themePreference.mode,
          home: const HomeShell(),
        ),
      ),
    );
  }
}
