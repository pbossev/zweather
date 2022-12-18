import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:zweather/models/db.dart';
import 'package:zweather/models/location.dart';
import 'package:zweather/models/temperature.dart';
import 'package:zweather/utils/zTextStyle.dart';
import 'package:zweather/utils/zColors.dart';
import 'package:zweather/utils/fsApi.dart';
import 'package:zweather/widgets/weather/zCurrent.dart';
import 'package:zweather/widgets/weather/zDaily.dart';
import 'package:zweather/widgets/weather/zHourly.dart';
import 'package:zweather/widgets/zContainer.dart';
import 'package:zweather/widgets/zLoad.dart';

class Weather extends StatefulWidget {
  final String id;
  const Weather({super.key, required this.id});

  @override
  State<Weather> createState() => _WeatherState();
}

class _WeatherState extends State<Weather> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<DB?>(
      future: zRead(),
      builder: (BuildContext context, AsyncSnapshot snapshot1) {
        if (snapshot1.connectionState == ConnectionState.done) {
          return FutureBuilder<Location?>(
            future: zGetLocation(widget.id),
            builder: (BuildContext context, AsyncSnapshot snapshot2) {
              if (snapshot2.connectionState == ConnectionState.done) {
                final int now =
                    ((DateTime.now().toUtc().millisecondsSinceEpoch /
                                3600000) // to hour
                            .truncate() * // hour to seconds
                        3600); //second timestamp truncated to hours
                return Scaffold(
                  appBar: AppBar(
                      centerTitle: false,
                      backgroundColor:
                          zColors.zColor(context, zColorTerm.primary),
                      elevation: 0,
                      leading: IconButton(
                        icon: FaIcon(
                          FontAwesomeIcons.lightChevronLeft,
                          size: 24.0,
                          color: zColors.zColor(context, zColorTerm.secondary),
                        ),
                        onPressed: () => Navigator.pop(context),
                      ),
                      title: Text(snapshot2.data.name,
                          style: zTextStyle.primaryTitle(context))),
                  body: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.vertical,
                      child: Column(
                        children: [
                          zContainer(
                            padding: const EdgeInsets.symmetric(
                                vertical: 10.0, horizontal: 20.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  '${snapshot2.data.temperature.hourly.temperature2M[0].round()}°',
                                  style: zTextStyle
                                      .primaryTitleHuge(context)
                                      .apply(
                                          fontSizeFactor: 2.0,
                                          fontWeightDelta: -1),
                                ),
                                const SizedBox(width: 10.0),
                                Flexible(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'High: ${snapshot2.data.temperature.daily.temperature2MMax[0].round()}° Low: ${snapshot2.data.temperature.daily.temperature2MMin[0].round()}°',
                                        style: zTextStyle.primaryBody(context),
                                      ),
                                      Text(
                                        wmo[snapshot2.data.temperature.daily
                                                .weathercode[0]] ??
                                            '',
                                        style: zTextStyle.primaryBody(context),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          zCurrent(
                            now: now,
                            location: snapshot2.data,
                            units: snapshot1.data.units,
                          ),
                          zHourly(
                              now: now,
                              location: snapshot2.data,
                              hr24: snapshot1.data.units.hr24),
                          zDaily(
                              now: now,
                              location: snapshot2.data,
                              hr24: snapshot1.data.units.hr24)
                        ],
                      ),
                    ),
                  ),
                );
              }
              return const zLoad();
            },
          );
        }
        return const zLoad();
      },
    );
  }
}
