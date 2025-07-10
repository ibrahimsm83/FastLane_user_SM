import 'package:flutter/material.dart';
import 'index_manager.dart';

TextStyle _getTextStyle(
    double fontSize, String fontFamily, FontWeight fontweight, Color color,
    double? figmaLineHeight,
    [Paint? foreground]) {
  return TextStyle(
      fontSize: fontSize,
      fontFamily: fontFamily,
      color: color,
      foreground: foreground,
      height: figmaLineHeight != null ? figmaLineHeight / fontSize : null,
      fontWeight: fontweight);
}

//regular Style
TextStyle getRegularStyle(
    {double fontSize = FontSize.s12, required Color color,double? lineHeight,}) {
  return _getTextStyle(
      fontSize, FontConstants.fontFamily, FontWeightManager.regular, color, lineHeight);
}

//light text style
TextStyle getlightStyle(
    {double fontSize = FontSize.s12, required Color color,double? lineHeight,}) {
  return _getTextStyle(
      fontSize, FontConstants.fontFamily, FontWeightManager.light, color,lineHeight );
}

//bold text style
TextStyle getboldStyle({double fontSize = FontSize.s12, required Color color,double? lineHeight,}) {
  return _getTextStyle(
      fontSize, FontConstants.fontFamily, FontWeightManager.bold, color,lineHeight);
}

//medium text style
TextStyle getmediumStyle(
    {double fontSize = FontSize.s12, required Color color,double? lineHeight,}) {
  return _getTextStyle(
      fontSize, FontConstants.fontFamily, FontWeightManager.medium, color,lineHeight);
}

//semibold text style
TextStyle getsemiboldStyle(
    {double fontSize = FontSize.s14, required Color color,double? lineHeight,}) {
  return _getTextStyle(
      fontSize, FontConstants.fontFamily, FontWeightManager.semibold, color,lineHeight);
}

//bold text style
TextStyle getextraboldStyle({double fontSize = FontSize.s18, required Color color,double? lineHeight,}) {
  return _getTextStyle(
      fontSize, FontConstants.fontFamily, FontWeightManager.extrabold, color,lineHeight);
}

//semibold text gradient style
