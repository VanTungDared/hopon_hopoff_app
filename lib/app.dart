import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hopon_hopoff_app/features/home/controllers/theme.dart';
import 'package:hopon_hopoff_app/features/home/view/home_page.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hopon_hopoff_app/routers/routerPage.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void configLoading() {
  EasyLoading.instance
    ..indicatorType = EasyLoadingIndicatorType.fadingCircle
    ..loadingStyle = EasyLoadingStyle.custom
    ..backgroundColor = Colors.transparent
    ..textColor = Colors.white
    ..maskColor = Colors.black.withValues(alpha: 0.4)
    ..indicatorColor = Colors.white
    ..dismissOnTap = false
    ..maskType = EasyLoadingMaskType.clear;
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: true,
      left: false,
      right: false,
      bottom: true,
      child: ScreenUtilInit(
        designSize: const Size(360, 690),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return GetMaterialApp(
            builder: (context, widget) {
              widget = EasyLoading.init()(context, widget);
              return widget;
            },
            debugShowCheckedModeBanner: false,

            theme: ThemeData(
              textTheme: GoogleFonts.quicksandTextTheme()
                  .apply(
                    bodyColor: Colors.black87,
                    displayColor: Colors.black87,
                  )
                  .copyWith(
                    bodyLarge: GoogleFonts.quicksand(
                      fontWeight: FontWeight.w600,
                    ),
                    bodyMedium: GoogleFonts.quicksand(
                      fontWeight: FontWeight.w500,
                    ),
                    bodySmall: GoogleFonts.quicksand(
                      fontWeight: FontWeight.w500,
                    ),
                    titleLarge: GoogleFonts.quicksand(
                      fontWeight: FontWeight.w700,
                    ),
                    titleMedium: GoogleFonts.quicksand(
                      fontWeight: FontWeight.w600,
                    ),
                    titleSmall: GoogleFonts.quicksand(
                      fontWeight: FontWeight.w600,
                    ),
                    labelLarge: GoogleFonts.quicksand(
                      fontWeight: FontWeight.w600,
                    ),
                    labelMedium: GoogleFonts.quicksand(
                      fontWeight: FontWeight.w500,
                    ),
                    labelSmall: GoogleFonts.quicksand(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
              scaffoldBackgroundColor: const Color(0xFFF5F5F5),
            ),

            darkTheme: ThemeData.light(),
            themeMode: ThemeMode.light,

            home: child, // 👈 dùng child để ScreenUtil hoạt động đúng
            initialBinding: BindingsBuilder(() {
              Get.put(ThemeController());
            }),
            getPages: pages,
            unknownRoute: pages[0],

            // 🔹 Localization
            locale: const Locale('vi'),
            supportedLocales: const [Locale('en'), Locale('vi')],
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
          );
        },
        child: HomePage(),
      ),
    );
  }
}
