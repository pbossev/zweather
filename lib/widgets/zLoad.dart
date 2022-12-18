import 'package:flutter/material.dart';
import 'package:zweather/utils/zColors.dart';

class zLoad extends StatelessWidget {
  const zLoad({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        CircularProgressIndicator(
            color: zColors.zColor(context, zColorTerm.secondary)),
      ],
    );
  }
}
