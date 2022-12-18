import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:zweather/utils/fsApi.dart';
import 'package:zweather/utils/zTextStyle.dart';
import 'package:zweather/utils/zColors.dart';
import 'package:zweather/widgets/zApp.dart';
import 'package:zweather/models/db.dart';
import 'package:zweather/widgets/zContainer.dart';
import 'package:zweather/widgets/zLoad.dart';

class Settings extends StatefulWidget {
  const Settings({Key? key}) : super(key: key);

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  List<String> themeModes = ['Dark', 'Light', 'System'];
  String? themeModeSelected;
  List<String> temperatureUnits = ['Fahrenheit', 'Celsius'];
  String? temperatureUnitSelected;
  List<String> windspeedUnits = ['mph', 'Km/h', 'm/s', 'Knots'];
  String? windspeedUnitSelected;
  List<String> precipitationUnits = ['Inch', 'Millimeter'];
  String? precipitationUnitSelected;
  bool? hr24;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        backgroundColor: zColors.zColor(context, zColorTerm.primary),
        elevation: 0,
        leading: IconButton(
          icon: FaIcon(
            FontAwesomeIcons.lightChevronLeft,
            size: 24.0,
            color: zColors.zColor(context, zColorTerm.secondary),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Settings', style: zTextStyle.primaryTitle(context)),
      ),
      body: Container(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            FutureBuilder<DB?>(
              future: zRead(),
              builder: (BuildContext context, AsyncSnapshot snapshot) {
                if (snapshot.data != null) {
                  switch (themeTypes.map((key, value) => MapEntry(value, key))[
                      snapshot.data.themeType]) {
                    case 0:
                      themeModeSelected = 'Dark';
                      break;
                    case 1:
                      themeModeSelected = 'Light';
                      break;
                    case 2:
                      themeModeSelected = 'System';
                      break;
                    default:
                  }
                  switch (snapshot.data.units.temperatureUnit) {
                    case 'fahrenheit':
                      temperatureUnitSelected = 'Fahrenheit';
                      break;
                    case 'celsius':
                      temperatureUnitSelected = 'Celsius';
                      break;
                    default:
                  }

                  switch (snapshot.data.units.windspeedUnit) {
                    case 'mph':
                      windspeedUnitSelected = 'mph';
                      break;
                    case 'kmh':
                      windspeedUnitSelected = 'Km/h';
                      break;
                    case 'ms':
                      windspeedUnitSelected = 'm/s';
                      break;
                    case 'kn':
                      windspeedUnitSelected = 'Knots';
                      break;
                    default:
                  }

                  switch (snapshot.data.units.precipitationUnit) {
                    case 'inch':
                      precipitationUnitSelected = 'Inch';
                      break;
                    case 'millimeter':
                      precipitationUnitSelected = 'Millimeter';
                      break;
                    default:
                  }

                  hr24 = snapshot.data.units.hr24;

                  return Expanded(
                      child: ListView(
                          shrinkWrap: true,
                          physics: const AlwaysScrollableScrollPhysics(),
                          children: [
                        zContainer(
                            padding: const EdgeInsets.all(20.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Theme',
                                  style: zTextStyle.greySubtitle(context),
                                ),
                                Divider(
                                  height: 10.0,
                                  color: zColors.zColor(
                                      context, zColorTerm.grey02),
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Theme',
                                      style: zTextStyle.primaryBody(context),
                                    ),
                                    DropdownButton(
                                        elevation: 0,
                                        iconEnabledColor: zColors.zColor(
                                            context, zColorTerm.secondary),
                                        value: themeModeSelected,
                                        items: themeModes
                                            .map((e) => DropdownMenuItem(
                                                value: e,
                                                child: Text(
                                                  e,
                                                  style: zTextStyle
                                                      .primaryBodySmall(
                                                          context),
                                                )))
                                            .toList(),
                                        onChanged: (item) async {
                                          switch (item as String?) {
                                            case 'Dark':
                                              zApp
                                                  .of(context)!
                                                  .changeTheme(ThemeMode.dark);
                                              snapshot.data.themeType =
                                                  ThemeMode.dark;
                                              break;
                                            case 'Light':
                                              zApp
                                                  .of(context)!
                                                  .changeTheme(ThemeMode.light);
                                              snapshot.data.themeType =
                                                  ThemeMode.light;
                                              break;
                                            case 'System':
                                              zApp.of(context)!.changeTheme(
                                                  ThemeMode.system);
                                              snapshot.data.themeType =
                                                  ThemeMode.system;
                                              break;
                                            default:
                                          }
                                          await zWrite(json
                                              .encode(snapshot.data.toJson()));
                                          setState(() => {});
                                        })
                                  ],
                                ),
                              ],
                            )),
                        zContainer(
                          padding: const EdgeInsets.all(20.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Units',
                                style: zTextStyle.greySubtitle(context),
                              ),
                              Divider(
                                height: 10.0,
                                color:
                                    zColors.zColor(context, zColorTerm.grey02),
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Temperature',
                                    style: zTextStyle.primaryBody(context),
                                  ),
                                  DropdownButton(
                                      elevation: 0,
                                      iconEnabledColor: zColors.zColor(
                                          context, zColorTerm.secondary),
                                      value: temperatureUnitSelected,
                                      items: temperatureUnits
                                          .map((e) => DropdownMenuItem(
                                              value: e,
                                              child: Text(
                                                e,
                                                style: zTextStyle
                                                    .primaryBodySmall(context),
                                              )))
                                          .toList(),
                                      onChanged: (item) async {
                                        snapshot.data.units.temperatureUnit =
                                            (item as String?)
                                                ?.toLowerCase()
                                                .replaceAll('/', '');
                                        await zWrite(json
                                            .encode(snapshot.data.toJson()));
                                        setState(() {});
                                      })
                                ],
                              ),
                              const SizedBox(height: 10.0),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Windspeed',
                                    style: zTextStyle.primaryBody(context),
                                  ),
                                  DropdownButton(
                                      elevation: 0,
                                      iconEnabledColor: zColors.zColor(
                                          context, zColorTerm.secondary),
                                      value: windspeedUnitSelected,
                                      items: windspeedUnits
                                          .map((e) => DropdownMenuItem(
                                              value: e,
                                              child: Text(
                                                e,
                                                style: zTextStyle
                                                    .primaryBodySmall(context),
                                              )))
                                          .toList(),
                                      onChanged: (item) async {
                                        snapshot.data.units.windspeedUnit =
                                            (item as String?)
                                                ?.toLowerCase()
                                                .replaceAll('/', '')
                                                .replaceAll('knots', 'kn');
                                        await zWrite(json
                                            .encode(snapshot.data.toJson()));
                                        setState(() {});
                                      })
                                ],
                              ),
                              const SizedBox(height: 10.0),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Precipitation',
                                    style: zTextStyle.primaryBody(context),
                                  ),
                                  DropdownButton(
                                      elevation: 0,
                                      iconEnabledColor: zColors.zColor(
                                          context, zColorTerm.secondary),
                                      value: precipitationUnitSelected,
                                      items: precipitationUnits
                                          .map((e) => DropdownMenuItem(
                                              value: e,
                                              child: Text(
                                                e,
                                                style: zTextStyle
                                                    .primaryBodySmall(context),
                                              )))
                                          .toList(),
                                      onChanged: (item) async {
                                        snapshot.data.units.precipitationUnit =
                                            (item as String?)
                                                ?.toLowerCase()
                                                .replaceAll('/', '');
                                        await zWrite(json
                                            .encode(snapshot.data.toJson()));
                                        setState(() {});
                                      })
                                ],
                              ),
                              const SizedBox(height: 10.0),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '24 Hour Time',
                                    style: zTextStyle.primaryBody(context),
                                  ),
                                  Switch.adaptive(
                                      value: hr24!,
                                      onChanged: (value) async {
                                        snapshot.data.units.hr24 = value;
                                        await zWrite(json
                                            .encode(snapshot.data.toJson()));
                                        setState(() {});
                                      })
                                ],
                              ),
                            ],
                          ),
                        )
                      ]));
                }

                return const zLoad();
              },
            ),
          ],
        ),
      ),
    );
  }
}
