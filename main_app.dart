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

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String q = '';
  String selectedLetter = 'الكل';
  final List<String> letters = ['الكل','أ','إ','ب','ت','ث','ج','ح','خ','د','ذ','ر','ز','س','ش','ص','ض','ط','ظ','ع','غ','ف','ق','ك','ل','م','ن','هـ','و','ي'];

  String getFirstLetter(String nameAr) {
    final t = nameAr.trim();
    if (t.startsWith('أ') || t.startsWith('إ') || t.startsWith('آ')) return 'أ';
    return t.isNotEmpty ? t[0] : '#';
  }

  @override
  Widget build(BuildContext context) {
    final list = allMedicines.where((m) {
      final matchQ = m.nameAr.contains(q) || m.nameEn.toLowerCase().contains(q.toLowerCase()) || m.usage.contains(q);
      final matchL = selectedLetter == 'الكل' || getFirstLetter(m.nameAr) == selectedLetter;
      return matchQ && matchL;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Andro'),
        actions: [
          IconButton(icon: const Icon(Icons.chat, color: Colors.greenAccent), onPressed: () => launchUrl(Uri.parse(devWhatsApp), mode: LaunchMode.externalApplication)),
          IconButton(icon: const Icon(Icons.facebook, color: Colors.blueAccent), onPressed: () => launchUrl(Uri.parse(devFacebook), mode: LaunchMode.externalApplication)),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Stack(
                children: [
                  Image.asset('assets/images/maryam.jpg', height: 140, width: double.infinity, fit: BoxFit.cover, errorBuilder: (_, __, ___) => Container(height: 140, color: const Color(0xFFE3F2FD), child: const Icon(Icons.favorite, size: 50, color: primary))),
                  Positioned(bottom: 0, left: 0, right: 0, child: Container(padding: const EdgeInsets.all(8), color: Colors.black54, child: const Text(stMaryVerse, textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)))),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: TextField(onChanged: (v) => setState(() => q = v), decoration: const InputDecoration(hintText: 'ابحث عن دواء...', prefixIcon: Icon(Icons.search), filled: true, fillColor: Colors.white)),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 45,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: letters.length,
              itemBuilder: (_, i) {
                final l = letters[i];
                final sel = selectedLetter == l;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: ChoiceChip(label: Text(l), selected: sel, selectedColor: primary, labelStyle: TextStyle(color: sel ? Colors.white : Colors.black), onSelected: (_) => setState(() => selectedLetter = l)),
                );
              },
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: list.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.72, crossAxisSpacing: 10, mainAxisSpacing: 10),
              itemBuilder: (_, i) {
                final m = list[i];
                return GestureDetector(
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailsScreen(m))),
                  child: Container(
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: ClipRRect(borderRadius: const BorderRadius.vertical(top: Radius.circular(14)), child: Image.network(m.imageUrl, width: double.infinity, fit: BoxFit.cover, errorBuilder: (_, __, ___) => Container(color: const Color(0xFFE3F2FD), child: const Icon(Icons.medication, size: 45, color: primary))))),
                        Padding(padding: const EdgeInsets.all(8), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(m.nameAr, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)), Text('${m.price} ج.م', style: const TextStyle(color: primary, fontWeight: FontWeight.bold, fontSize: 12))])),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class DetailsScreen extends StatelessWidget {
  final Medicine m;
  const DetailsScreen(this.m, {super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(m.nameAr)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(borderRadius: BorderRadius.circular(16), child: Image.network(m.imageUrl, height: 180, width: double.infinity, fit: BoxFit.cover, errorBuilder: (_, __, ___) => Container(height: 180, color: const Color(0xFFE3F2FD), child: const Icon(Icons.medication, size: 70, color: primary)))),
          const SizedBox(height: 12),
          Text(m.nameAr, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          Text(m.nameEn, style: const TextStyle(color: Colors.grey)),
          Text('${m.price} ج.م', style: const TextStyle(fontSize: 18, color: primary, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Text('علاج إيه؟: ${m.usage}', style: const TextStyle(fontSize: 14)),
          const SizedBox(height: 6),
          Text('طريقة الاستعمال: ${m.dosage}', style: const TextStyle(fontSize: 14)),
          const SizedBox(height: 16),
          ElevatedButton.icon(style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF25D366), foregroundColor: Colors.white), onPressed: () => launchUrl(Uri.parse('$devWhatsApp?text=استفسار عن ${m.nameAr}'), mode: LaunchMode.externalApplication), icon: const Icon(Icons.chat), label: const Text('استفسر واتساب')),
        ],
      ),
    );
  }
}
