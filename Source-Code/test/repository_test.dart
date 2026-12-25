import 'package:flutter_test/flutter_test.dart';
import 'package:playgroundlens/core/utils/id_generator.dart';
import 'package:playgroundlens/data/local_storage_service.dart';
import 'package:playgroundlens/data/playground_repository.dart';
import 'package:playgroundlens/models/damage_photo.dart';
import 'package:playgroundlens/models/enums.dart';
import 'package:playgroundlens/state/app_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
  });

  test('repository loads null when storage is empty and round-trips state',
      () async {
    final storage = LocalStorageService(await SharedPreferences.getInstance());
    final repository = PlaygroundRepository(storage);

    expect(await repository.load(), isNull);

    final original = AppController();
    await repository.save(original.state);

    final reloaded = await repository.load();
    expect(reloaded, isNotNull);
    expect(reloaded!.sites, hasLength(2));
    expect(reloaded.equipment, hasLength(8));
    expect(reloaded.inspections, hasLength(2));
    expect(reloaded.repairs, hasLength(3));
    expect(reloaded.photos.first.dataBase64,
        original.photos.first.dataBase64);
  });

  test('controller persists edits across simulated restarts', () async {
    final storage = LocalStorageService(await SharedPreferences.getInstance());
    final repository = PlaygroundRepository(storage);

    final first = AppController(repository: repository);
    await first.initialize();
    first.setThemePreference(ThemePreference.dark);
    first.addPhoto(
      DamagePhoto(
        id: generateId('photo'),
        caption: 'New damage evidence',
        dataBase64: 'AAAA',
        capturedAt: DateTime(2026, 12, 25),
      ),
    );
    await repository.save(first.state);

    final restarted = AppController(repository: repository);
    await restarted.initialize();
    expect(restarted.themePreference, ThemePreference.dark);
    expect(restarted.photos.any((p) => p.caption == 'New damage evidence'),
        isTrue);

    restarted.resetDemoData();
    await repository.save(restarted.state);
    expect(restarted.photos, hasLength(3));
  });

  test('corrupted JSON falls back to demo state', () async {
    SharedPreferences.setMockInitialValues({
      LocalStorageService.stateKey: '{not-valid-json',
    });
    final storage = LocalStorageService(await SharedPreferences.getInstance());
    final repository = PlaygroundRepository(storage);

    expect(await repository.load(), isNull);
    final controller = AppController(repository: repository);
    await controller.initialize();
    expect(controller.sites, hasLength(2));
  });
}
