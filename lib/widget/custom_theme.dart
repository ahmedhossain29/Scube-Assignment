import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:scube/utils/constraints.dart';



class MyTheme {
  static final borderRadius = BorderRadius.circular(10.0);
  static final theme = ThemeData(
      brightness: Brightness.light,
      primaryColor: whiteColor,

      scaffoldBackgroundColor: scaffoldBgColor,
      bottomSheetTheme: const BottomSheetThemeData(backgroundColor: whiteColor),

      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        centerTitle: true,
        scrolledUnderElevation: 0.0,
        titleTextStyle: GoogleFonts.roboto(
            color: blackColor, fontSize: 20, fontWeight: FontWeight.bold),
        iconTheme: const IconThemeData(color: blackColor),
        elevation: 0,
      ),
      textTheme: GoogleFonts.interTextTheme(
        TextTheme(
          bodySmall: GoogleFonts.inter(fontSize: 14, height: 1.83),
          bodyLarge: GoogleFonts.inter(
              fontSize: 16, fontWeight: FontWeight.w500, height: 1.375),
          bodyMedium: GoogleFonts.inter(fontSize: 14, height: 1.5714),
          labelLarge: GoogleFonts.inter(
              fontSize: 16, height: 2, fontWeight: FontWeight.w600),
          titleLarge: GoogleFonts.inter(
              fontSize: 16, height: 2, fontWeight: FontWeight.w600),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(double.infinity, 64),
          backgroundColor: whiteColor,
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.0)),
        ),
      ),
      textButtonTheme: const TextButtonThemeData(
        style: ButtonStyle(
            shadowColor: WidgetStatePropertyAll(transparent),
            elevation: WidgetStatePropertyAll(0.0),
            iconSize: WidgetStatePropertyAll(20.0),
            splashFactory: NoSplash.splashFactory,
            overlayColor: WidgetStatePropertyAll(
              (transparent),
            ),
            padding: WidgetStatePropertyAll(EdgeInsets.zero)),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        elevation: 3,
        backgroundColor: whiteColor,
        showUnselectedLabels: true,
        selectedLabelStyle: GoogleFonts.inter(
          fontWeight: FontWeight.w400,
          color: textColor,
          fontSize: 14.0,
        ),
        unselectedLabelStyle: GoogleFonts.inter(
          fontWeight: FontWeight.w400,
          color: blackColor,
          fontSize: 14.0,
        ),
        selectedItemColor: textColor,
        unselectedItemColor: blackColor,
      ),

      inputDecorationTheme: InputDecorationTheme(
        isDense: true,
        hintStyle: GoogleFonts.inter(
          fontWeight: FontWeight.w400,
          fontSize: 14.0,
          color: const Color(0xFF5E5E5E),
        ),
        labelStyle: GoogleFonts.inter(
          fontWeight: FontWeight.w400,
          fontSize: 14.0,
          color: hintTextColor,
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 18.0, horizontal: 12.0),

          border: OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: const BorderSide(
            color: borderColor,
            width: 1
          ),
        ),
          focusedBorder: OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: const BorderSide(
              color: borderColor,
              width: 1
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: const BorderSide(
              color: borderColor,
             width: 1
          ),
        ),
        fillColor: whiteColor,
        filled: true,
      ),
      textSelectionTheme:  TextSelectionThemeData(
        cursorColor: blackColor,
        selectionColor: primaryColor.withOpacity(0.5),
        selectionHandleColor: primaryColor,
      ),
      progressIndicatorTheme:
      const ProgressIndicatorThemeData(color: primaryColor));
}