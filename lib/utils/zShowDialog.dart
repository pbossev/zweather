import 'package:flutter/material.dart';

dynamic zShowDialog(BuildContext context, Widget child) {
  return showGeneralDialog(
      context: context,
      pageBuilder: (BuildContext buildContext, Animation<double> animation,
          Animation<double> secondaryAnimation) {
        return child;
      },
      barrierDismissible: true,
      barrierColor: Colors.black12,
      barrierLabel: '',
      transitionBuilder: (BuildContext context, Animation<double> animation,
          Animation<double> secondaryAnimation, Widget child) {
        return FadeTransition(
          opacity: animation,
          child: child,
        );
      },
      transitionDuration: const Duration(milliseconds: 500));
}
