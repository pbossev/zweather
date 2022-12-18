import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:zweather/utils/zTextStyle.dart';
import 'package:zweather/utils/zColors.dart';
import 'package:zweather/utils/fsApi.dart';

// ignore: must_be_immutable
class zSearchSuggestion extends StatefulWidget {
  final List<String> locationID;
  final String id;
  final String name;
  final String subText;
  const zSearchSuggestion(
      {super.key,
      required this.locationID,
      required this.id,
      required this.name,
      required this.subText});

  @override
  State<zSearchSuggestion> createState() => _zSearchSuggestionState();
}

class _zSearchSuggestionState extends State<zSearchSuggestion> {
  List<String>? locationID;
  bool _loading = false;

  @override
  void initState() {
    locationID = widget.locationID;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (locationID?.contains(widget.id) == true) {
      return GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: () async {
            setState(() => _loading = true);
            await zDeleteLocation(widget.id);
            locationID = (await zGetLocations())?.keys.toList() ?? [];
            setState(() => _loading = false);
          },
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10.0),
            width: double.infinity,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.name,
                      style: zTextStyle.greyBody(context),
                    ),
                    Text(
                      widget.subText,
                      style: zTextStyle.greySubtitle(context),
                    ),
                  ],
                ),
                FaIcon(
                  FontAwesomeIcons.lightCheck,
                  color: zColors.zColor(context, zColorTerm.grey02),
                )
              ],
            ),
          ));
    } else if (_loading) {
      return GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: () async {
            setState(() => _loading = true);
            await zDeleteLocation(widget.id);
            locationID = (await zGetLocations())?.keys.toList() ?? [];
            setState(() => _loading = false);
          },
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10.0),
            width: double.infinity,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.name,
                      style: zTextStyle.greyBody(context),
                    ),
                    Text(
                      widget.subText,
                      style: zTextStyle.greySubtitle(context),
                    ),
                  ],
                ),
                Container(
                  height: 20.0,
                  width: 20.0,
                  margin: const EdgeInsets.only(right: 2.0),
                  child: CircularProgressIndicator(
                      strokeWidth: 2.0,
                      color: zColors.zColor(context, zColorTerm.grey02)),
                ),
              ],
            ),
          ));
    } else {
      return GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () async {
          setState(() => _loading = true);
          await zAddLocation(widget.id);
          locationID = (await zGetLocations())?.keys.toList() ?? [];
          setState(() => _loading = false);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10.0),
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.name,
                style: zTextStyle.primaryBody(context),
              ),
              Text(
                widget.subText,
                style: zTextStyle.primarySubtitle(context),
              ),
            ],
          ),
        ),
      );
    }
  }
}
