import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'firebase_options.dart';
import 'src/app.dart';
import 'src/features/auth/auth_service.dart';
import 'src/features/navigation/app_controller.dart';
import 'src/features/projects/project_controller.dart';
import 'src/features/projects/project_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();

  late final ProjectStore projectStore;
  try {
    projectStore = await ProjectStore.open();
  } catch (_) {
    projectStore = ProjectStore.inMemory();
  }

  var firebaseReady = false;
  try {
    await Firebase.initializeApp(
      options: PixoraFirebaseOptions.currentPlatform,
    );
    firebaseReady = true;
  } on FirebaseException {
    // Firebase options are supplied by FlutterFire during platform setup.
    // The app stays usable in guest mode until that setup is complete.
  } catch (_) {
    // Missing platform configuration must not prevent local app access.
  }

  Get.put(
    AppController(
      initialName: GetStorage().read<String>('display_name') ?? 'Creator',
    ),
    permanent: true,
  );
  Get.put(
    AuthService(
      firebaseReady: firebaseReady,
      auth: firebaseReady ? FirebaseAuth.instance : null,
    ),
    permanent: true,
  );
  final projectController = Get.put(
    ProjectController(projectStore),
    permanent: true,
  );
  projectController.load();
  if (firebaseReady && FirebaseAuth.instance.currentUser != null) {
    Get.find<AppController>().setUser(
      name:
          FirebaseAuth.instance.currentUser?.displayName ??
          FirebaseAuth.instance.currentUser?.email?.split('@').first ??
          'Creator',
      guest: false,
    );
  }
  runApp(const PixoraApp());
}
