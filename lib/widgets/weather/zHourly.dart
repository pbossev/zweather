import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:zweather/models/location.dart';
import 'package:zweather/utils/zColors.dart';
import 'package:zweather/utils/zTextStyle.dart';
import 'package:zweather/utils/zTime.dart';
import 'package:zweather/widgets/zContainer.dart';

class zHourly extends StatefulWidget {
  final List<int> showIndexes = const [
    0,
    1,
    2,
    3,
    4,
    5,
    6,
    7,
    8,
    9,
    10,
    11,
    12,
    13,
    14,
    15,
    16,
    17,
    18,
    19,
    20,
    21,
    22,
    23
  ];
  final int now;
  final Location location;
  final bool hr24;
  const zHourly(
      {super.key,
      required this.now,
      required this.location,
      required this.hr24});

  @override
  State<zHourly> createState() => _zHourlyState();
}

class _zHourlyState extends State<zHourly> {
  bool _graph = false;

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

  @override
  Widget build(BuildContext context) {
    final lineBarsData = [
      LineChartBarData(
          isCurved: true,
          showingIndicators: List.generate(24, (index) => index),
          color: zColors.rgb.green,
          dotData: FlDotData(show: false),
          spots: List.generate(
                  26,
                  (index) => [
                        index,
                        widget.location.temperature!.hourly.time
                                .indexOf(widget.now) +
                            index
                      ])
              .map((e) => FlSpot(
                  e[0].toDouble(),
                  widget.location.temperature!.hourly.temperature2M[e[1]]
                      .round()
                      .toDouble()))
              .toList())
    ];

    final tooltipsOnBar = lineBarsData[0];

    return zContainer(
        padding: const EdgeInsets.symmetric(vertical: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      FaIcon(
                        FontAwesomeIcons.lightCalendarDay,
                        size: 16.0,
                        color: zColors.zColor(context, zColorTerm.grey02),
                      ),
                      const SizedBox(
                        width: 10.0,
                      ),
                      Text(
                        'Hourly forecast',
                        style: zTextStyle.greySubtitle(context),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Text(_graph ? 'Tab' : 'Graph',
                          style: zTextStyle.greySubtitle(context)),
                      const SizedBox(
                        width: 10.0,
                      ),
                      _graph
                          ? IconButton(
                              constraints: const BoxConstraints(
                                  maxHeight: 20.0, maxWidth: 20.0),
                              padding: const EdgeInsets.all(0.0),
                              onPressed: () => setState(() => _graph = false),
                              icon: FaIcon(
                                FontAwesomeIcons.lightRectangleVerticalHistory,
                                color: zColors.zColor(
                                    context, zColorTerm.secondary),
                                size: 16.0,
                              ))
                          : IconButton(
                              constraints: const BoxConstraints(
                                  maxHeight: 20.0, maxWidth: 20.0),
                              padding: const EdgeInsets.all(0.0),
                              onPressed: () => setState(() => _graph = true),
                              icon: FaIcon(
                                FontAwesomeIcons.lightChartLine,
                                color: zColors.zColor(
                                    context, zColorTerm.secondary),
                                size: 16.0,
                              )),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Divider(
                height: 10.0,
                thickness: 1.0,
                color: zColors.zColor(context, zColorTerm.grey02),
              ),
            ),
            _graph
                ? SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Container(
                      height: 150.0,
                      width: 1600.0,
                      padding: const EdgeInsets.symmetric(horizontal: 40.0),
                      child: LineChart(LineChartData(
                        minX: 0.0,
                        maxX: 23.0,
                        minY: (List.generate(
                                    24,
                                    (index) => widget.location.temperature!
                                        .hourly.temperature2M[widget
                                            .location.temperature!.hourly.time
                                            .indexOf(widget.now) +
                                        index]).reduce(
                                    (curr, next) => curr < next ? curr : next) -
                                5)
                            .toDouble(),
                        maxY: (List.generate(
                                    24,
                                    (index) => widget.location.temperature!
                                        .hourly.temperature2M[widget
                                            .location.temperature!.hourly.time
                                            .indexOf(widget.now) +
                                        index]).reduce(
                                    (curr, next) => curr > next ? curr : next) +
                                10)
                            .toDouble(),
                        showingTooltipIndicators: widget.showIndexes
                            .map((i) => ShowingTooltipIndicators([
                                  LineBarSpot(
                                      tooltipsOnBar,
                                      lineBarsData.indexOf(tooltipsOnBar),
                                      tooltipsOnBar.spots[i])
                                ]))
                            .toList(),
                        lineTouchData: LineTouchData(
                          enabled: false,
                          getTouchedSpotIndicator: (LineChartBarData barData,
                              List<int> spotIndexes) {
                            return spotIndexes.map((index) {
                              return TouchedSpotIndicatorData(
                                FlLine(color: Colors.transparent),
                                FlDotData(
                                  show: false,
                                ),
                              );
                            }).toList();
                          },
                          touchTooltipData: LineTouchTooltipData(
                              tooltipBgColor: Colors.transparent,
                              tooltipRoundedRadius: 8,
                              getTooltipItems:
                                  (List<LineBarSpot> lineBarsSpot) {
                                return lineBarsSpot.map((lineBarSpot) {
                                  return LineTooltipItem(
                                    '${lineBarSpot.y.toInt()}°',
                                    zTextStyle
                                        .primaryBodySmall(context)
                                        .apply(fontSizeDelta: -3.0),
                                  );
                                }).toList();
                              }),
                        ),
                        gridData: FlGridData(show: false),
                        borderData: FlBorderData(show: false),
                        titlesData: FlTitlesData(
                          rightTitles: AxisTitles(
                              sideTitles: SideTitles(showTitles: false)),
                          topTitles: AxisTitles(
                              sideTitles: SideTitles(showTitles: false)),
                          bottomTitles: AxisTitles(
                              sideTitles: SideTitles(
                                  showTitles: true,
                                  interval: 1,
                                  getTitlesWidget: (index, meta) {
                                    if (index.toInt() == 0) {
                                      return SideTitleWidget(
                                        axisSide: meta.axisSide,
                                        space: 8.0,
                                        child: Text('Now',
                                            style: zTextStyle
                                                .primaryBodySmall(context)
                                                .apply(fontSizeDelta: -3.0)),
                                      );
                                    } else {
                                      return SideTitleWidget(
                                        axisSide: meta.axisSide,
                                        space: 8.0,
                                        child: Text(
                                            zTime(
                                                (DateTime.fromMillisecondsSinceEpoch(
                                                        (widget
                                                                    .location
                                                                    .temperature!
                                                                    .hourly
                                                                    .time[widget
                                                                        .location
                                                                        .temperature!
                                                                        .hourly
                                                                        .time
                                                                        .indexOf(widget
                                                                            .now) +
                                                                    index
                                                                        .toInt()] +
                                                                widget
                                                                    .location
                                                                    .temperature!
                                                                    .utcOffsetSeconds) *
                                                            1000,
                                                        isUtc: true))
                                                    .hour,
                                                widget.hr24),
                                            style: zTextStyle
                                                .primaryBodySmall(context)
                                                .apply(fontSizeDelta: -3.0)),
                                      );
                                    }
                                  })),
                          leftTitles: AxisTitles(
                              sideTitles: SideTitles(
                            showTitles: false,
                          )),
                        ),
                        lineBarsData: lineBarsData,
                      )),
                    ),
                  )
                : Padding(
                    padding: const EdgeInsets.only(left: 10.0),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                          children: _intersperse(
                              VerticalDivider(
                                width: 10.0,
                                thickness: 5.0,
                                color: zColors.zColor(
                                    context, zColorTerm.secondary),
                              ),
                              List.generate(
                                  24,
                                  (index) => [
                                        index == 0 ? true : false,
                                        widget.location.temperature!.hourly.time
                                                .indexOf(widget.now) +
                                            index
                                      ]).map<Widget>((e) => Container(
                                  padding: const EdgeInsets.all(10.0),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        '${widget.location.temperature!.hourly.temperature2M[e[1] as int].round().toString()}°',
                                        style: zTextStyle.primaryBody(context),
                                      ),
                                      const SizedBox(height: 5.0),
                                      e[0] as bool
                                          ? Text(
                                              'Now',
                                              style: zTextStyle
                                                  .primaryBodySmall(context),
                                            )
                                          : Text(
                                              zTime(
                                                  (DateTime.fromMillisecondsSinceEpoch(
                                                          (widget
                                                                      .location
                                                                      .temperature!
                                                                      .hourly
                                                                      .time[e[
                                                                          1]
                                                                      as int] +
                                                                  widget
                                                                      .location
                                                                      .temperature!
                                                                      .utcOffsetSeconds) *
                                                              1000,
                                                          isUtc: true))
                                                      .hour,
                                                  widget.hr24),
                                              style: zTextStyle
                                                  .primaryBodySmall(context),
                                            ),
                                    ],
                                  )))).toList()),
                    ),
                  ),
          ],
        ));
  }
}
