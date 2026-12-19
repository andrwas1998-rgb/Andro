import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'medicines_data.dart';

const Color primary = Color(0xFF2E7D6B);
const String devName = 'Eng. Andro Sameh';
const String devWhatsApp = 'https://wa.me/201223855155';
const String devFacebook = 'https://www.facebook.com/share/1JHD5mE6L2/';
const String stMaryVerse = '«هُوَذَا مُنْذُ الآنَ جَمِيعُ الأَجْيَالِ تُطَوِّبُنِي» — لوقا 1:48';

void main() => runApp(const AndroApp());

class AndroApp extends StatelessWidget {
  const AndroApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: const Locale('ar'),
      supportedLocales: const [Locale('ar')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: primary),
        textTheme: GoogleFonts.cairoTextTheme(),
        appBarTheme: const AppBarTheme(backgroundColor: primary, foregroundColor: Colors.white),
      ),
      builder: (context, child) => Directionality(textDirection: TextDirection.rtl, child: child!),
      home: const HomeScreen(),
    );
  }
}
