//created by: FAMZY Codeworks

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rehan_trader_website/core/constants/app_constants.dart';
import 'package:rehan_trader_website/core/routes/app_routes.dart';
import 'package:rehan_trader_website/view-models/controllers/screen_size_controller.dart';
import 'package:rehan_trader_website/views/ui/screens/dashboard-screen/dashboard_screen.dart';
import 'package:rehan_trader_website/views/widgets/background_wrapper.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _navigationTimer;
  @override
  void initState() {
    super.initState();
    debugPrint('*********splash Screen started');
  //   Timer(const Duration(seconds: 2), () async {

  // //     // Only redirect if we are still on the root route
  // // if (ModalRoute.of(context)?.settings.name == AppRoutes.splash) {
   
  
  // //     // SharedPreferences prefs = await SharedPreferences.getInstance();
  // //     // bool isRememberMeChecked = prefs.getBool('isRememberMeChecked') ?? false;

  // //     debugPrint('*********splash Screen ready to navigate to home screen');
  // //     Navigator.pushReplacement(
  // //       context,
  // //       MaterialPageRoute(
  // //         builder: (context) =>
  // //             // isRememberMeChecked ? DashboardScreen() :
  // //             // LoginScreen()
  // //             // HomeScreen(),
  // //             DashboardScreen(),
  // //       ),
  // //     );
  // //   }

  //  // Only redirect if we are still on the splash route
  // final currentRoute = ModalRoute.of(context)?.settings.name;
  // if (currentRoute == '/' || currentRoute == AppRoutes.splash) {
  //   debugPrint('Splash: navigating to dashboard');
  //   Navigator.pushReplacement(
  //     context,
  //     MaterialPageRoute(builder: (context) => const DashboardScreen()),
  //   );
  // } else {
  //   debugPrint('Splash: deep link detected ($currentRoute), skipping redirect');
  // }
  //   });
  // }

   _navigationTimer = Timer(
      const Duration(seconds: 2),
      () {
        if (!mounted) return;

        final route = ModalRoute.of(context);

        // Only navigate when splash is the currently visible route.
        if (route == null ||
            !route.isCurrent ||
            route.settings.name != AppRoutes.splash) {
          return;
        }

        debugPrint('Splash: navigating to dashboard');

        Navigator.pushReplacementNamed(
          context,
          AppRoutes.dashboard,
        );
      },
    );
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();
    super.dispose();
  }


  @override
  void didChangeDependencies() {
    // PRE-CACHE: Loads the optimized background image into memory
    // immediately to prevent the "white flash" or frame skipping.
    precacheImage(const AssetImage(AppConstants.splashScreenBgImage), context);
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    // final screenController = Provider.of<ScreenSizeController>(context);
    // // screenController.updateScreenSize(context);
    // final isSmallScreen = screenController.isSmallScreen;
    final isSmallScreen = ResponsiveHelper.isMobile(context);
    return
    // AppAuthBackground(
    //   child:
    BackgroundWrapper(
      imagePath: AppConstants.appBgImage,

      child: Column(
        mainAxisAlignment: .start,
        children: [
          // SizedBox(
          //   height: .2.sh,
          //   width: .5.sw,
          //   child: CustomImageView(
          //     imagePath: AppConstants.companyLogo,
          //     height: .1.sh,
          //     width: .2.sw,

          //     fit: BoxFit.cover,
          //   ),
          // ),
          SizedBox(height: isSmallScreen ? 150.h : 20.h),
          Image.asset(
            AppConstants.companyLogo,
            height: isSmallScreen ? .25.sh : .5.sh,
            width: isSmallScreen ? .4.sw : .25.sw,
            fit: BoxFit.fill,
          ),
          SizedBox(height: 10.h),
          Text(
            'WELCOME',
            textAlign: .center,
            style: GoogleFonts.poppins(
              fontSize: isSmallScreen ? 36.sp : 24.sp,
              fontWeight: FontWeight.bold,
              color: AppConstants.primaryColor,
              decoration: TextDecoration.none,
            ),
          ),
          SizedBox(height: 20.h),
          SpinKitSpinningLines(
            color: AppConstants.primaryColor,
            size: 70.r,
            lineWidth: 2.r,
          ),
        ],
      ),
    );
    // );
  }
}
