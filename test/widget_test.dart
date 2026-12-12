import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:pixora_ai/src/core/theme/pixora_theme.dart';
import 'package:pixora_ai/src/features/auth/auth_service.dart';
import 'package:pixora_ai/src/features/navigation/app_controller.dart';
import 'package:pixora_ai/src/features/navigation/app_shell.dart';
import 'package:pixora_ai/src/features/projects/project_controller.dart';
import 'package:pixora_ai/src/features/projects/project_store.dart';

void main() {
  setUp(() {
    Get.testMode = true;
    Get.put(AppController());
    Get.put(AuthService(firebaseReady: false, auth: null));
    Get.put(ProjectController(ProjectStore.inMemory()));
  });

  tearDown(() => Get.reset());

  testWidgets('mobile navigation opens the project screen', (tester) async {
    await tester.pumpWidget(
      GetMaterialApp(theme: PixoraTheme.light, home: const AppShell()),
    );
    await tester.pumpAndSettle();

    expect(find.text('Hello, Creator'), findsOneWidget);
    await tester.tap(find.text('Projects').last);
    await tester.pumpAndSettle();

    expect(find.text('Your projects'), findsOneWidget);
    expect(find.text('Choose a photo'), findsOneWidget);
  });

  testWidgets('tool catalog cards open an honest unconfigured state', (
    tester,
  ) async {
    await tester.pumpWidget(
      GetMaterialApp(theme: PixoraTheme.light, home: const AppShell()),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Remove background'));
    await tester.pumpAndSettle();

    expect(find.text('PIXORA AI TOOL'), findsOneWidget);
    expect(
      find.textContaining(
        'AI service is not configured yet. Please configure the provider to use this feature.',
      ),
      findsOneWidget,
    );
  });
}
