import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:zweather/models/location.dart';
import 'package:zweather/utils/zColors.dart';
import 'package:zweather/utils/zTextStyle.dart';
import 'package:zweather/widgets/zContainer.dart';

final Map<int, String> weekday = {
  1: 'Monday',
  2: 'Tuesday',
  3: 'Wednesday',
  4: 'Thursday',
  5: 'Friday',
  6: 'Saturday',
  7: 'Sunday',
};

class zDaily extends StatefulWidget {
  final List<int> showIndexes = const [0, 1, 2, 3, 4, 5, 6];
  final int now;
  final Location location;
  final bool hr24;
  const zDaily(
      {super.key,
      required this.now,
      required this.location,
      required this.hr24});

  @override
  State<zDaily> createState() => _zDailyState();
}

class _zDailyState extends State<zDaily> {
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
          showingIndicators: [0, 1, 2, 3, 4, 5, 6],
          color: zColors.rgb.red,
          dotData: FlDotData(show: false),
          spots: List.generate(7, (index) => index)
              .map((e) => FlSpot(
                  e.toDouble(),
                  widget.location.temperature!.daily.temperature2MMax[e]
                      .round()
                      .toDouble()))
              .toList()),
      LineChartBarData(
          isCurved: true,
          showingIndicators: [0, 1, 2, 3, 4, 5, 6],
          color: zColors.rgb.blue,
          dotData: FlDotData(show: false),
          spots: List.generate(7, (index) => index)
              .map((e) => FlSpot(
                  e.toDouble(),
                  widget.location.temperature!.daily.temperature2MMin[e]
                      .round()
                      .toDouble()))
              .toList())
    ];

    final tooltipsOnBar1 = lineBarsData[0];
    final tooltipsOnBar2 = lineBarsData[1];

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
                      FontAwesomeIcons.lightCalendarWeek,
                      size: 16.0,
                      color: zColors.zColor(context, zColorTerm.grey02),
                    ),
                    const SizedBox(
                      width: 10.0,
                    ),
                    Text(
                      'Daily forecast',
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
                              FontAwesomeIcons.lightRectangleHistory,
                              color:
                                  zColors.zColor(context, zColorTerm.secondary),
                              size: 16.0,
                            ))
                        : IconButton(
                            constraints: const BoxConstraints(
                                maxHeight: 20.0, maxWidth: 20.0),
                            padding: const EdgeInsets.all(0.0),
                            onPressed: () => setState(() => _graph = true),
                            icon: FaIcon(
                              FontAwesomeIcons.lightChartLine,
                              color:
                                  zColors.zColor(context, zColorTerm.secondary),
                              size: 16.0,
                            )),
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
            _graph
                ? Container(
                    height: 200.0,
                    width: 1600.0,
                    padding: const EdgeInsets.only(
                      left: 15.0,
                      right: 15.0,
                      bottom: 10.0,
                    ),
                    child: LineChart(LineChartData(
                      minX: 0.0,
                      maxX: 6.0,
                      minY: (List.generate(
                                  7,
                                  (index) => widget.location.temperature!.daily
                                      .temperature2MMin[index]).reduce(
                                  (curr, next) => curr < next ? curr : next) -
                              5)
                          .toDouble(),
                      maxY: (List.generate(
                                  7,
                                  (index) => widget.location.temperature!.daily
                                      .temperature2MMax[index]).reduce(
                                  (curr, next) => curr > next ? curr : next) +
                              20)
                          .toDouble(),
                      showingTooltipIndicators: widget.showIndexes
                          .map((i) => ShowingTooltipIndicators([
                                LineBarSpot(
                                    tooltipsOnBar1,
                                    lineBarsData.indexOf(tooltipsOnBar1),
                                    tooltipsOnBar1.spots[i]),
                                LineBarSpot(
                                    tooltipsOnBar2,
                                    lineBarsData.indexOf(tooltipsOnBar2),
                                    tooltipsOnBar2.spots[i])
                              ]))
                          .toList(),
                      lineTouchData: LineTouchData(
                        enabled: false,
                        getTouchedSpotIndicator:
                            (LineChartBarData barData, List<int> spotIndexes) {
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
                            getTooltipItems: (List<LineBarSpot> lineBarsSpot) {
                              return lineBarsSpot.map((lineBarSpot) {
                                return LineTooltipItem(
                                  '${lineBarSpot.y.toInt()}°',
                                  lineBarsSpot.indexOf(lineBarSpot) == 1
                                      ? zTextStyle
                                          .greySubtitle(context)
                                          .apply(fontSizeDelta: -3.0)
                                      : zTextStyle
                                          .primaryBodySmall(context)
                                          .apply(fontSizeDelta: -3.0),
                                );
                              }).toList();
                            }),
                      ),
                      betweenBarsData: [
                        BetweenBarsData(
                            fromIndex: 0,
                            toIndex: 1,
                            gradient: LinearGradient(
                                begin: Alignment.bottomCenter,
                                end: Alignment.topCenter,
                                colors: [zColors.rgb.blue, zColors.rgb.red]))
                      ],
                      gridData: FlGridData(show: false),
                      borderData: FlBorderData(show: false),
                      titlesData: FlTitlesData(
                          show: true,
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
                                        child: Text('Today',
                                            textAlign: TextAlign.start,
                                            style: zTextStyle
                                                .primaryBodySmall(context)
                                                .apply(fontSizeDelta: -3.0)),
                                      );
                                    } else {
                                      return SideTitleWidget(
                                        axisSide: meta.axisSide,
                                        space: 8.0,
                                        child: Text(
                                            '${weekday[(DateTime.fromMillisecondsSinceEpoch((widget.location.temperature!.daily.time[index.toInt()] + widget.location.temperature!.utcOffsetSeconds) * 1000, isUtc: true)).weekday]}'
                                                .substring(0, 3),
                                            textAlign: TextAlign.start,
                                            style: zTextStyle
                                                .primaryBodySmall(context)
                                                .apply(fontSizeDelta: -3.0)),
                                      );
                                    }
                                  })),
                          leftTitles: AxisTitles(
                              sideTitles: SideTitles(showTitles: false))),
                      lineBarsData: lineBarsData,
                    )),
                  )
                : SingleChildScrollView(
                    scrollDirection: Axis.vertical,
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: _intersperse(
                            Divider(
                              height: 15.0,
                              thickness: 1.0,
                              color: zColors.zColor(context, zColorTerm.grey02),
                            ),
                            List.generate(7, (index) => index)
                                .map<Widget>((e) => Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        e == 0
                                            ? Text(
                                                'Today',
                                                style: zTextStyle
                                                    .primaryBodySmall(context),
                                              )
                                            : Text(
                                                '${weekday[(DateTime.fromMillisecondsSinceEpoch((widget.location.temperature!.daily.time[e] + widget.location.temperature!.utcOffsetSeconds) * 1000, isUtc: true)).weekday]}',
                                                style: zTextStyle
                                                    .primaryBodySmall(context),
                                              ),
                                        Row(
                                          children: [
                                            Text(
                                              'H:${widget.location.temperature!.daily.temperature2MMax[e].round().toString()}°  L:${widget.location.temperature!.daily.temperature2MMin[e].round().toString()}°',
                                              style: zTextStyle
                                                  .primaryBodySmall(context),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ))).toList()),
                  ),
          ],
        ));
  }
}
