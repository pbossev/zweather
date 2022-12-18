import 'package:flutter/material.dart';
import 'package:zweather/utils/zColors.dart';

class zContainer extends StatelessWidget {
  final EdgeInsets padding;
  final Widget child;
  final double? height;
  const zContainer(
      {super.key, required this.child, required this.padding, this.height});

  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
          color: zColors.zColor(context, zColorTerm.grey03),
          borderRadius: BorderRadius.circular(18.0),
          border: Border.fromBorderSide(BorderSide(
              width: 1.0,
              color: zColors.zColor(context, zColorTerm.secondary),
              style: BorderStyle.solid)),
        ),
        margin: const EdgeInsets.symmetric(vertical: 10.0),
        padding: padding,
        width: double.infinity,
        height: height,
        child: child);
  }
}
