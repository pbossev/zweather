import 'package:flutter/material.dart';
import 'package:zweather/screens/home.dart';
import 'package:zweather/widgets/zScrollBehavior.dart';
import 'package:zweather/utils/zColors.dart';

class zApp extends StatefulWidget {
  final ThemeMode? themeMode;
  final bool firstOpen;
  const zApp({
    Key? key,
    required this.firstOpen,
    required this.themeMode,
  }) : super(key: key);

  @override
  State<zApp> createState() => zAppState();

  static zAppState? of(BuildContext context) =>
      context.findAncestorStateOfType<zAppState>();
}

class zAppState extends State<zApp> {
  ThemeMode? _themeMode;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        builder: (BuildContext context, Widget? child) {
          return ScrollConfiguration(
            behavior: zScrollBehavior(),
            child: child!,
          );
        },
        debugShowCheckedModeBanner: false,
        home: Home(firstOpen: widget.firstOpen),
        theme: ThemeData(
          brightness: Brightness.light,
          scaffoldBackgroundColor: zColors.light.primary,
          dialogBackgroundColor: zColors.light.primary,
          backgroundColor: zColors.light.primary,
          primaryColor: zColors.light.secondary,
          hintColor: zColors.light.grey01,
          errorColor: zColors.light.grey02,
          splashFactory: NoSplash.splashFactory,
          outlinedButtonTheme: OutlinedButtonThemeData(
              style: ButtonStyle(
                  side: MaterialStateProperty.all<BorderSide>(BorderSide(
                      width: 1.0,
                      color: zColors.light.secondary,
                      style: BorderStyle.solid)),
                  shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                      RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18.0),
                          side: BorderSide(color: zColors.light.secondary))))),
          iconTheme: IconThemeData(size: 24.0, color: zColors.light.secondary),
        ),
        darkTheme: ThemeData(
            brightness: Brightness.dark,
            scaffoldBackgroundColor: zColors.dark.primary,
            dialogBackgroundColor: zColors.dark.primary,
            backgroundColor: zColors.dark.primary,
            primaryColor: zColors.dark.secondary,
            hintColor: zColors.dark.grey01,
            errorColor: zColors.dark.grey02,
            splashFactory: NoSplash.splashFactory,
            outlinedButtonTheme: OutlinedButtonThemeData(
                style: ButtonStyle(
                    side: MaterialStateProperty.all<BorderSide>(BorderSide(
                        width: 1.0,
                        color: zColors.dark.secondary,
                        style: BorderStyle.solid)),
                    shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                        RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18.0),
                            side: BorderSide(color: zColors.dark.secondary))))),
            iconTheme:
                IconThemeData(size: 24.0, color: zColors.dark.secondary)),
        themeMode: _themeMode ?? widget.themeMode);
  }

  void changeTheme(ThemeMode themeMode) {
    setState(() {
      _themeMode = themeMode;
    });
  }
}
