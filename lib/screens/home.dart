import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:zweather/screens/weather.dart';
import 'package:zweather/utils/fsApi.dart';
import 'package:zweather/utils/zShowDialog.dart';
import 'package:zweather/utils/zTextStyle.dart';
import 'package:zweather/utils/zColors.dart';
import 'package:zweather/widgets/zContainer.dart';
import 'package:zweather/widgets/zPageRoute.dart';
import 'package:zweather/screens/search.dart';
import 'package:zweather/screens/settings.dart';
import 'package:zweather/models/location.dart';
import 'package:zweather/models/temperature.dart';

class Home extends StatefulWidget {
  final bool firstOpen;
  const Home({super.key, required this.firstOpen});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  bool _firstOpen = true;

  void _showDialog() {
    zShowDialog(
        context,
        Dialog(
          elevation: 0,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(18.0)),
          child: Container(
            decoration: BoxDecoration(
                color: zColors.zColor(context, zColorTerm.grey03),
                borderRadius: BorderRadius.circular(18.0),
                border: Border.fromBorderSide(BorderSide(
                    width: 1.0,
                    color: zColors.zColor(context, zColorTerm.secondary),
                    style: BorderStyle.solid))),
            padding: const EdgeInsets.all(30.0),
            child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const FaIcon(
                        FontAwesomeIcons.lightCloudCheck,
                        size: 40.0,
                      ),
                      const SizedBox(width: 10.0),
                      Text('zWeather',
                          textAlign: TextAlign.center,
                          style: zTextStyle.primaryTitleBig(context)),
                    ],
                  ),
                  const SizedBox(height: 10.0),
                  Text('A cleaner weather app, made by Zlushiie',
                      textAlign: TextAlign.center,
                      style: zTextStyle.primaryBodySmall(context)),
                  const SizedBox(height: 10.0),
                  Container(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context, 'Close'),
                      child: Text('Close',
                          style: zTextStyle.primaryBodySmall(context)),
                    ),
                  ),
                ]),
          ),
        ));
  }

  @override
  Widget build(BuildContext context) {
    if (widget.firstOpen && _firstOpen) {
      _firstOpen = false;
      Future.delayed(Duration.zero, () => _showDialog());
    }
    return RefreshIndicator(
        strokeWidth: 2.0,
        color: zColors.zColor(context, zColorTerm.secondary),
        backgroundColor: Colors.transparent,
        onRefresh: () async {
          await zUpdate();
          setState(() => {});
        },
        child: Scaffold(
          appBar: AppBar(
              centerTitle: false,
              backgroundColor: zColors.zColor(context, zColorTerm.primary),
              elevation: 0,
              title: Text('zWeather', style: zTextStyle.primaryTitle(context)),
              actions: [
                IconButton(
                    onPressed: () async {
                      await Navigator.push(
                          context, zPageRoute(child: const Settings()));
                      await zUpdate().then((_) => setState(() => {}));
                    },
                    icon: FaIcon(
                      FontAwesomeIcons.lightGear,
                      color: zColors.zColor(context, zColorTerm.secondary),
                    )),
                IconButton(
                    onPressed: () => _showDialog(),
                    icon: FaIcon(
                      FontAwesomeIcons.lightCircleInfo,
                      color: zColors.zColor(context, zColorTerm.secondary),
                    )),
              ]),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Column(
              children: [
                FutureBuilder<Map<String, Location?>?>(
                  future: zGetLocations(),
                  builder: (BuildContext context, AsyncSnapshot snapshot) {
                    if (!snapshot.hasData) {
                      return Container();
                    }
                    if (snapshot.data!.isNotEmpty) {
                      if (snapshot.data is Map<String, Location?>) {
                        final list =
                            (snapshot.data.values.toList() as List<Location?>);
                        return Expanded(
                            child: ReorderableListView.builder(
                          onReorder: (oldIndex, newIndex) async {
                            if (newIndex > oldIndex) {
                              newIndex -= 1;
                            }
                            var current = await zRead();
                            var currentLocations =
                                snapshot.data.entries.toList();
                            final MapEntry<String, Location?> location =
                                currentLocations.removeAt(oldIndex);
                            currentLocations.insert(newIndex, location);
                            current!.locations =
                                Map.fromEntries(currentLocations);
                            await zWrite(json.encode(current.toJson()));
                            setState(() {});
                          },
                          physics: const AlwaysScrollableScrollPhysics(),
                          itemCount: list.length,
                          itemBuilder: (BuildContext context, int i) {
                            return GestureDetector(
                                key: ValueKey(list[i]!.id),
                                behavior: HitTestBehavior.translucent,
                                onTap: () async {
                                  await Navigator.push(
                                      context,
                                      zPageRoute(
                                          child: Weather(id: list[i]!.id)));
                                },
                                child: zContainer(
                                  padding: const EdgeInsets.all(20.0),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Flexible(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              list[i]!.name,
                                              style: zTextStyle
                                                  .primaryTitle(context),
                                            ),
                                            FittedBox(
                                              fit: BoxFit.fitWidth,
                                              child: Text(
                                                  wmo[list[i]!
                                                          .temperature!
                                                          .daily
                                                          .weathercode[0]] ??
                                                      '',
                                                  style: zTextStyle
                                                      .primaryBody(context)),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Text(
                                        '${list[i]!.temperature?.hourly.temperature2M[0].round()}°',
                                        style: zTextStyle
                                            .primaryTitleHuge(context),
                                      ),
                                    ],
                                  ),
                                ));
                          },
                        ));
                      } else {
                        return Container();
                      }
                    } else {
                      return Container();
                    }
                  },
                ),
              ],
            ),
          ),
          floatingActionButton: FloatingActionButton(
            elevation: 0,
            backgroundColor: zColors.zColor(context, zColorTerm.secondary),
            onPressed: () async {
              await Navigator.push(context, zPageRoute(child: const Search()));
              await zUpdate().then((_) => setState(() => {}));
            },
            child: FaIcon(
              FontAwesomeIcons.plus,
              color: zColors.zColor(context, zColorTerm.primary),
            ),
          ),
        ));
  }
}
