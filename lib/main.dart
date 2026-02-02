import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:rtype/game/audio_manager.dart';

import 'app/rtype_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);

  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  await AudioManager.preload();

  runApp(const RTypeApp());
}