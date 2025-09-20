import 'package:flutter/material.dart';

class ColorManager {
  static Color primary = HexColor.fromHex('#FFFFFF');
  static Color secondary = HexColor.fromHex('#FFD104');
  static Color tertiary = HexColor.fromHex('#000000');
  static Color hintTextColor = HexColor.fromHex('#AAAAAA');
  static Color buttonStartRideColor = HexColor.fromHex('#00FF00');
  static Color rateColor = HexColor.fromHex('#DF023D');
  static Color policyTextColor = HexColor.fromHex('#5E5E5E');
}

extension HexColor on Color {
  static Color fromHex(String hexColorSting) {
    hexColorSting = hexColorSting.replaceAll('#', '');
    if (hexColorSting.length == 6) {
      hexColorSting = 'FF' + hexColorSting;
    }
    return Color(int.parse(hexColorSting, radix: 16));
  }
}
