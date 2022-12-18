import 'package:flutter/material.dart';
import 'package:zweather/utils/zColors.dart';

class zTextStyle {
  static TextStyle primaryTitle(BuildContext context) {
    return TextStyle(
        fontSize: 24.0,
        color: zColors.zColor(context, zColorTerm.secondary),
        fontWeight: FontWeight.w300);
  }

  static TextStyle primaryTitleBig(BuildContext context) {
    return TextStyle(
        fontSize: 40.0,
        color: zColors.zColor(context, zColorTerm.secondary),
        fontWeight: FontWeight.w300);
  }

  static TextStyle primaryTitleHuge(BuildContext context) {
    return TextStyle(
        fontSize: 48.0,
        color: zColors.zColor(context, zColorTerm.secondary),
        fontWeight: FontWeight.w300);
  }

  static TextStyle primaryBody(BuildContext context) {
    return TextStyle(
        fontSize: 20.0,
        color: zColors.zColor(context, zColorTerm.secondary),
        fontWeight: FontWeight.w300);
  }

  static TextStyle primaryBodySmall(BuildContext context) {
    return TextStyle(
        fontSize: 16.0,
        color: zColors.zColor(context, zColorTerm.secondary),
        fontWeight: FontWeight.w300);
  }

  static TextStyle primarySubtitle(BuildContext context) {
    return TextStyle(
        fontSize: 16.0,
        color: zColors.zColor(context, zColorTerm.grey01),
        fontWeight: FontWeight.w300);
  }

  static TextStyle secondaryTitle(BuildContext context) {
    return TextStyle(
        fontSize: 24.0,
        color: zColors.zColor(context, zColorTerm.primary),
        fontWeight: FontWeight.w500);
  }

  static TextStyle secondaryBody(BuildContext context) {
    return TextStyle(
        fontSize: 20.0,
        color: zColors.zColor(context, zColorTerm.primary),
        fontWeight: FontWeight.w300);
  }

  static TextStyle greyBody(BuildContext context) {
    return TextStyle(
        fontSize: 20.0,
        color: zColors.zColor(context, zColorTerm.grey02),
        fontWeight: FontWeight.w300);
  }

  static TextStyle greySubtitle(BuildContext context) {
    return TextStyle(
        fontSize: 16.0,
        color: zColors.zColor(context, zColorTerm.grey02),
        fontWeight: FontWeight.w300);
  }
}
