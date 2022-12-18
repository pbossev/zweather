import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:zweather/utils/zColors.dart';
import 'package:zweather/utils/zTextStyle.dart';

class zSearchSuggestionContainer extends StatefulWidget {
  final int status;
  final String name;
  final String subText;
  const zSearchSuggestionContainer(
      {super.key,
      required this.status,
      required this.name,
      required this.subText});

  @override
  State<zSearchSuggestionContainer> createState() =>
      _zSearchSuggestionContainerState();
}

class _zSearchSuggestionContainerState
    extends State<zSearchSuggestionContainer> {
  @override
  Widget build(BuildContext context) {
    switch (widget.status) {
      case 0: //not added
        return Container(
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
        );
      case 1: //loading
        return Container(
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
              CircularProgressIndicator(
                  color: zColors.zColor(context, zColorTerm.grey02))
            ],
          ),
        );
      case 2: //added
        return Container(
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
        );
      default:
        return Container();
    }
  }
}
