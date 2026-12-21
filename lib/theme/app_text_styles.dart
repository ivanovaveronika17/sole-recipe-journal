import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  static TextStyle get heading => GoogleFonts.cormorantGaramond(
    fontSize: 36,
    fontWeight: FontWeight.w500,
    color: AppColors.primaryText,
  );

  static TextStyle get headingItalic => GoogleFonts.cormorantGaramond(
    fontSize: 34,
    fontStyle: FontStyle.italic,
    color: AppColors.oliveGreen,
  );

  static TextStyle get title => GoogleFonts.cormorantGaramond(
    fontSize: 26,
    fontWeight: FontWeight.w600,
    color: AppColors.primaryText,
  );

  static TextStyle get subtitle => GoogleFonts.dmSans(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: AppColors.earthBrown,
  );

  static TextStyle get body => GoogleFonts.dmSans(
    fontSize: 14,
    color: AppColors.primaryText,
  );

  static TextStyle get caption => GoogleFonts.dmSans(
    fontSize: 11,
    letterSpacing: 1.2,
    fontWeight: FontWeight.w500,
    color: AppColors.secondaryText,
  );

  static TextStyle get button => GoogleFonts.dmSans(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );
}
