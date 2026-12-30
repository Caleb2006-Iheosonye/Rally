import 'package:material_ui/material_ui.dart';

// Rally palette, copied from rally-ui.html (the only values used in the design).
// Color(0xAARRGGBB): the first two digits are opacity (FF = fully opaque),
// the next six are the hex. Overlay opacity: 50% = 0x80, 65% = 0xA6.

class DarkColors {
  static const background = Color(0xFF0F1020); // scaffold
  static const surface = Color(0xFF181A30); // cards, inputs, bottom bar, sheets
  static const surfaceAlt = Color(0xFF222543); // chips, icon boxes, bar tracks
  static const border = Color(0xFF2F3358); // all 1px borders, dividers
  static const text = Color(0xFFF1F2FB); // headlines, body
  static const textSec = Color(0xFFA9ADCF); // subtitles, helper text
  static const textMuted = Color(0xFF6F74A0); // captions, hints, inactive icons
  static const primary = Color(0xFF7C6CFF); // buttons, hero, active tab
  static const onPrimary = Color(0xFFFFFFFF); // text and icons on primary
  static const accent = Color(0xFFFF8A65); // streak flame, progress fills
  static const success = Color(0xFF34D399); // completed, positive change
  static const warning = Color(0xFFFBBF24); // rest day, caution
  static const error = Color(0xFFFF6B81); // errors, delete, log out
  static const info = Color(0xFF38BDF8); // tips, info banners
  static const overlay = Color(0xA6060714); // scrim behind bottom sheets
}

class LightColors {
  static const background = Color(0xFFF5F4FF); // scaffold
  static const surface = Color(0xFFFFFFFF); // cards, inputs, bottom bar, sheets
  static const surfaceAlt = Color(0xFFECEAFB); // chips, icon boxes, bar tracks
  static const border = Color(0xFFD9D6F2); // all 1px borders, dividers
  static const text = Color(0xFF14142B); // headlines, body
  static const textSec = Color(0xFF50537A); // subtitles, helper text
  static const textMuted = Color(0xFF8487AB); // captions, hints, inactive icons
  static const primary = Color(0xFF5B4BE8); // buttons, hero, active tab
  static const onPrimary = Color(0xFFFFFFFF); // text and icons on primary
  static const accent = Color(0xFFE4572E); // streak flame, progress fills
  static const success = Color(0xFF12A06B); // completed, positive change
  static const warning = Color(0xFFB7791F); // rest day, caution
  static const error = Color(0xFFD6334F); // errors, delete, log out
  static const info = Color(0xFF1479B8); // tips, info banners
  static const overlay = Color(0x8014142B); // scrim behind bottom sheets
}
