import 'package:flutter/material.dart';
import 'package:zweather/widgets/zApp.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:zweather/utils/fsApi.dart';

void main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  bool firstOpen = false;
  var result = await zRead();
  if (result == null) {
    await init();
    firstOpen = true;
  } else {
    await zUpdate();
    firstOpen = false;
  }
  FlutterNativeSplash.remove();
  runApp(zApp(
    firstOpen: firstOpen,
    themeMode: result?.themeType ?? ThemeMode.system,
  ));
}
