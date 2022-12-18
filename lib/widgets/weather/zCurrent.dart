import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:zweather/models/db.dart';
import 'package:zweather/models/location.dart';
import 'package:zweather/utils/zColors.dart';
import 'package:zweather/utils/zTextStyle.dart';
import 'package:zweather/widgets/zContainer.dart';

class zCurrent extends StatefulWidget {
  final int? now;
  final Location? location;
  final Units? units;
  const zCurrent(
      {super.key,
      required this.now,
      required this.location,
      required this.units});

  @override
  State<zCurrent> createState() => _zCurrentState();
}

class _zCurrentState extends State<zCurrent> {
  Iterable<T> _intersperse<T>(T element, Iterable<T> iterable) sync* {
    final iterator = iterable.iterator;
    if (iterator.moveNext()) {
      yield iterator.current;
      while (iterator.moveNext()) {
        yield element;
        yield iterator.current;
      }
    }
  }

  String _getWindDirectionUnit(double degrees) {
    final dirs = [
      "North",
      "NNE",
      "NE",
      "ENE",
      "East",
      "ESE",
      "SE",
      "SSE",
      "South",
      "SSW",
      "SW",
      "WSW",
      "West",
      "WNW",
      "NW",
      "NNW"
    ];
    final ix = (degrees + 11.25) ~/ 22.5;
    return dirs[ix % 16];
  }

  String _getWindspeedUnit() {
    switch (widget.units!.windspeedUnit) {
      case 'mph':
        return 'mph';
      case 'kmh':
        return 'Km/h';
      case 'ms':
        return 'm/s';
      case 'kn':
        return 'Knots';
      default:
        return 'mph';
    }
  }

  @override
  Widget build(BuildContext context) {
    return zContainer(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    FaIcon(
                      FontAwesomeIcons.lightClock,
                      size: 16.0,
                      color: zColors.zColor(context, zColorTerm.grey02),
                    ),
                    const SizedBox(
                      width: 10.0,
                    ),
                    Text(
                      'Current Info',
                      style: zTextStyle.greySubtitle(context),
                    ),
                  ],
                ),
              ],
            ),
            Divider(
              height: 10.0,
              thickness: 1.0,
              color: zColors.zColor(context, zColorTerm.grey02),
            ),
            const SizedBox(height: 5.0),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              Expanded(
                  child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: _intersperse(const SizedBox(height: 5.0), [
                  Text(
                    'Feels Like: ${widget.location!.temperature!.hourly.apparentTemperature[0].round()}°',
                    style: zTextStyle.primaryBodySmall(context),
                  ),
                  Text(
                    'Cloudcover: ${widget.location!.temperature!.hourly.cloudcover[0].round()}%',
                    style: zTextStyle.primaryBodySmall(context),
                  ),
                  Text(
                    'Wind Direction: ${_getWindDirectionUnit(widget.location!.temperature!.hourly.winddirection10M[0])}',
                    style: zTextStyle.primaryBodySmall(context),
                  ),
                  Text(
                    'Wind Gusts: ${widget.location!.temperature!.hourly.windgusts10M[0].round()} ${_getWindspeedUnit()}',
                    style: zTextStyle.primaryBodySmall(context),
                  ),
                  Text(
                    'Wind Speed: ${widget.location!.temperature!.hourly.windspeed10M[0].round()} ${_getWindspeedUnit()}',
                    style: zTextStyle.primaryBodySmall(context),
                  ),
                ]).toList(),
              )),
              Expanded(
                  child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: _intersperse(const SizedBox(height: 5.0), [
                  Text(
                    'Dewpoint: ${widget.location!.temperature!.hourly.dewpoint2M[0].round()}°',
                    style: zTextStyle.primaryBodySmall(context),
                  ),
                  Text(
                    'Precipitation: ${widget.location!.temperature!.daily.precipitationSum[0].round()} ${widget.units!.precipitationUnit == 'Millimeter' ? 'mm' : 'in'}',
                    style: zTextStyle.primaryBodySmall(context),
                  ),
                  Text(
                    'Snowfall: ${widget.location!.temperature!.daily.precipitationSum[0].round()} ${widget.units!.precipitationUnit == 'Millimeter' ? 'mm' : 'in'}',
                    style: zTextStyle.primaryBodySmall(context),
                  ),
                  Text(
                    'Showers: ${widget.location!.temperature!.daily.showersSum[0].round()} ${widget.units!.precipitationUnit == 'Millimeter' ? 'mm' : 'in'}',
                    style: zTextStyle.primaryBodySmall(context),
                  ),
                  Text(
                    'Rain: ${widget.location!.temperature!.daily.rainSum[0].round()} ${widget.units!.precipitationUnit == 'Millimeter' ? 'mm' : 'in'}',
                    style: zTextStyle.primaryBodySmall(context),
                  ),
                ]).toList(),
              )),
            ]),
          ],
        ));
  }
}
