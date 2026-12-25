import 'package:material_ui/material_ui.dart';

import 'core/theme/app_theme.dart';
import 'data/local_storage_service.dart';
import 'data/playground_repository.dart';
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
  AppController? _controller;

  @override
  void initState() {
    super.initState();
    if (widget.controller != null) {
      _controller = widget.controller;
      _controller!.initialize();
    } else {
      _initLocalController();
    }
  }

  Future<void> _initLocalController() async {
    final storage = await LocalStorageService.create();
    final controller = AppController(
      repository: PlaygroundRepository(storage),
    );
    await controller.initialize();
    if (mounted) setState(() => _controller = controller);
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;
    if (controller == null) {
      return const MaterialApp(
        title: 'PlaygroundLens',
        debugShowCheckedModeBanner: false,
        home: Scaffold(body: Center(child: CircularProgressIndicator())),
      );
    }
    return AppScope(
      controller: controller,
      child: ListenableBuilder(
        listenable: controller,
        builder: (context, _) => MaterialApp(
          title: 'PlaygroundLens',
          debugShowCheckedModeBanner: false,
          theme: buildLightTheme(),
          darkTheme: buildDarkTheme(),
          themeMode: controller.themePreference.mode,
          home: const HomeShell(),
        ),
      ),
    );
  }
}
