import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

// A class to hold all global constants for the project.
// The private constructor `_()` prevents instantiation of this utility class.
class AppConstants {
  AppConstants._(); // Private constructor

  // --- Colors ---
  // static const Color primaryColor = Color.fromARGB(255, 0, 57, 2);

  static const Color primaryColor = Color.fromARGB(255, 60, 130, 140);
  static const Color secondaryColor = Color.fromARGB(255, 0, 150, 103);
  static const Color tertiaryColor = Color.fromARGB(255, 0, 255, 225);
  static const Color primaryTransGColor = Color.fromARGB(50, 0, 150, 110);
  static const Color secondaryTransGColor = Color.fromARGB(225, 0, 30, 30);
  static const Color tertiaryTransGColor = Color.fromARGB(92, 0, 96, 80);
  static const Color lightGreen = Color.fromARGB(150, 100, 200, 100);
  static const Color lightRed = Color.fromARGB(150, 255, 40, 30);
  static const Color transRColor = Color.fromARGB(155, 255, 155, 155);
  static const Color famzyGold = Color.fromARGB(255, 180, 150, 30);
  static const Color transGrey = Color.fromARGB(159, 100, 100, 100);
  // Using getters instead of static variables for dynamic colors (as it first need to fully initialize before assigning it)
  static Color get blackColorP7 => Colors.black.withAlpha((255 * 0.7).round());
  static Color get blackColorP5 => Colors.black.withAlpha((255 * 0.5).round());
  static Color get blackColorP3 => Colors.black.withAlpha((255 * 0.3).round());
  static Color get whiteColorP9 => Colors.white.withAlpha((255 * 0.9).round());
  static Color get whiteColorP7 => Colors.white.withAlpha((255 * 0.7).round());
  static Color get whiteColorP5 => Colors.white.withAlpha((255 * 0.5).round());
  static Color get whiteColorP3 => Colors.white.withAlpha((255 * 0.3).round());

  // --- Auth UI Colors ---
  static const Color authBgColor = Color(0xFFF5F5F5);
  static const Color authCardColor = Colors.white;
  static const Color googleBlue = Color(0xFF4285F4);

  // social media button colors
  static const Color whatsappGreen = Color(0xFF25D366);
  static const Color instagramPink = Color(0xFFE4405F);
  static const Color facebookBlue = Color(0xFF1877F2);

  //general
  static const Color accentColor = Color.fromARGB(200, 100, 200, 255);
  static const Color textColor = Colors.black87;
  static const Color errorColor = Color.fromARGB(255, 100, 15, 0);

  // --- Specific Text Styles (from your example) ---
  static TextStyle appBarTextStyle = GoogleFonts.playfairDisplay(
    fontWeight: FontWeight.bold,
    fontSize: 25.sp,
    wordSpacing: 5,
    color: Colors.white,
  );
  static TextStyle screenTitleTextStyle = GoogleFonts.playfairDisplay(
    fontSize: 40.sp,
    fontWeight: FontWeight.bold,
    color: AppConstants.tertiaryColor,
  );
  static TextStyle destNameTextStyle =
      //  TextStyle(
      //   fontSize: 60.sp,
      //   fontWeight: FontWeight.bold,
      //   color: Colors.white,
      // );
      GoogleFonts.playpenSansArabic(
        // Or GoogleFonts.anton, etc.an
        fontSize: 40.sp,
        fontWeight: FontWeight.bold,
        color: Colors.white,
        letterSpacing: -1.5, // Tight spacing looks better for large titles
      );
  static final ThemeData customSelectionTheme = ThemeData.light().copyWith(
    textSelectionTheme: const TextSelectionThemeData(
      selectionColor: tertiaryColor,
      selectionHandleColor: secondaryColor,
      cursorColor: secondaryColor,
    ),
  );
  //common button style
  static ButtonStyle primaryButtonStyle = ElevatedButton.styleFrom(
    backgroundColor: primaryColor,
    foregroundColor: Colors.white,
    minimumSize: Size(double.infinity, 50.h),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
  );
  //google button style
  static ButtonStyle googleButtonStyle = ElevatedButton.styleFrom(
    backgroundColor: Colors.white,
    foregroundColor: Colors.black,
    minimumSize: Size(double.infinity, 50.h),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
    side: const BorderSide(color: Colors.black12),
  );

  static TextStyle sendButtonTextStyle = TextStyle(
    color: AppConstants.whiteColorP5, //was p5
    fontWeight: FontWeight.bold,
    fontSize: 12.sp,
  );

  //auth cards style
  static BoxDecoration glassCardDecoration = BoxDecoration(
    borderRadius: BorderRadius.circular(15.r),
    color: AppConstants.primaryTransGColor,
    border: Border.all(color: Colors.white, width: .5.w),
  );

  static final elevatedButtonTextStyle = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 22.sp,
    fontWeight: FontWeight.lerp(FontWeight.w500, FontWeight.w600, 0.5),
  );
  //snackbar title
  static final TextStyle snackbarTitle = GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );

  //snackbar message
  static final TextStyle snackbarMessage = GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppConstants.whiteColorP9,
  );

  //background image path
  // static const String mainScreenBgImage = 'assets/images/bg-mainscreen.jpg';
  // static const String conversationsScreenBgImage =
  //     'assets/images/bg-conversations.jpg';
  // static const String bookingsScreenBgImage = 'assets/images/bg-bookings.jpg';
  // static const String appBgImage = 'assets/images/bg-app.webp';
  static const String splashScreenBgImage =
      'assets/images/splash-screen-bg.jpg';
  static const String businessDisplayImage =
      'assets/images/business-display-image.png';
  static const String appBgImage = 'assets/images/app-bg.png';

  // //logo image path
  // static const String famzyLogoimage = 'assets/logos/FAMZYLogo.png';
  // static const String googleLogoimage = 'assets/logos/google_logo.png';
  static const String companyLogo = 'assets/logos/company-logo.png';
  // static const String companyLogos = 'assets/logos/company-logos.png';

  // //animation path
  // static const String successAnimation = 'assets/animations/success.json';
  // static const String errorAnimation = 'assets/animations/error.json';
}
