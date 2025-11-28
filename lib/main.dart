import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import 'features/meet_canaries/bindings/meet_canaries_binding.dart';
import 'features/meet_canaries/views/meet_canaries_screen.dart';
import 'features/meet_canaries/views/profile_screen.dart';

void main() {
  runApp(const TripBffDemoApp());
}

class TripBffDemoApp extends StatelessWidget {
  const TripBffDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    final base = ThemeData.dark();
    final colorScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFFFEC729),
      brightness: Brightness.dark,
    );

    final textTheme = GoogleFonts.poppinsTextTheme(
      base.textTheme,
    ).apply(bodyColor: Colors.white, displayColor: Colors.white);

    final theme = base.copyWith(
      scaffoldBackgroundColor: const Color(0xFF0D0D0D),
      colorScheme: colorScheme,
      textTheme: textTheme,
      appBarTheme: base.appBarTheme.copyWith(
        backgroundColor: Colors.transparent,
        elevation: 0,
        titleTextStyle: textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w700,
        ),
        centerTitle: false,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFFEC729),
          foregroundColor: Colors.black,
          textStyle: textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      cardColor: const Color(0xFF1C1C1E),
    );

    return GetMaterialApp(
      title: 'TripBFF Canary Matching',
      debugShowCheckedModeBanner: false,
      theme: theme,
      initialRoute: MeetCanariesScreen.routeName,
      initialBinding: MeetCanariesBinding(),
      getPages: [
        GetPage(
          name: MeetCanariesScreen.routeName,
          page: () => const MeetCanariesScreen(),
        ),
        GetPage(
          name: ProfileScreen.routeName,
          page: () => const ProfileScreen(),
        ),
      ],
    );
  }
}
