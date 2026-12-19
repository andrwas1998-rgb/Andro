import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'medicines_data.dart';

const Color primary = Color(0xFF2E7D6B);
const Color primaryDark = Color(0xFF1E5A4D);
const Color primaryLight = Color(0xFFE3F2FD);
const String devName = 'Eng. Andro Sameh';
const String devEmail = 'andrwas1998@gmail.com';
const String devPhone = '+20 122 385 5155';
const String devWhatsApp = 'https://wa.me/201223855155';
const String devFacebook = 'https://www.facebook.com/share/1JHD5mE6L2/';
const String stMaryVerse = '«هُوَذَا مُنْذُ الآنَ جَمِيعُ الأَجْيَالِ تُطَوِّبُنِي» — إنجيل لوقا 1:48';

class AppStrings {
  static const Map<String, Map<String, String>> _s = {
    'ar': {'appName': 'Eng. Andro', 'search': 'ابحث عن دواء...', 'home': 'الرئيسية', 'settings': 'الإعدادات', 'language': 'اللغة', 'about': 'عن التطبيق', 'contact': 'تواصل معنا', 'whatsapp': 'واتساب', 'facebook': 'فيسبوك', 'usage': 'علاج إيه؟', 'dosage': 'طريقة الاستعمال', 'ask': 'استفسر واتساب', 'noRes': 'لا توجد نتائج'},
    'en': {'appName': 'Eng. Andro', 'search': 'Search for medicine...', 'home': 'Home', 'settings': 'Settings', 'language': 'Language', 'about': 'About', 'contact': 'Contact Us', 'whatsapp': 'WhatsApp', 'facebook': 'Facebook', 'usage': 'Used for?', 'dosage': 'Dosage', 'ask': 'Ask on WhatsApp', 'noRes': 'No results'},
    'fr': {'appName': 'Eng. Andro', 'search': 'Rechercher un médicament...', 'home': 'Accueil', 'settings': 'Paramètres', 'language': 'Langue', 'about': 'À propos', 'contact': 'Contactez-nous', 'whatsapp': 'WhatsApp', 'facebook': 'Facebook', 'usage': 'Pour quoi?', 'dosage': 'Posologie', 'ask': 'Demander sur WhatsApp', 'noRes': 'Aucun résultat'},
  };

  static String t(BuildContext context, String key) {
    final lang = Localizations.localeOf(context).languageCode;
    return _s[lang]?[key] ?? _s['ar']![key] ?? key;
  }
}

class LocaleProvider extends ChangeNotifier {
  Locale _locale = const Locale('ar');
  Locale get locale => _locale;
  void setLocale(Locale l) {
    _locale = l;
    notifyListeners();
  }
}

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => LocaleProvider(),
      child: const AndroApp(),
    ),
  );
}

class AndroApp extends StatelessWidget {
  const AndroApp({super.key});
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<LocaleProvider>();
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: provider.locale,
      supportedLocales: const [Locale('ar'), Locale('en'), Locale('fr')],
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
      builder: (context, child) => Directionality(
        textDirection: provider.locale.languageCode == 'ar' ? TextDirection.rtl : TextDirection.ltr,
        child: child!,
      ),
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
      final matchQ = m.nameAr.contains(q) || m.nameEn.toLowerCase().contains(q.toLowerCase()) || m.usage.contains(q) || m.category.contains(q);
      final matchL = selectedLetter == 'الكل' || getFirstLetter(m.nameAr) == selectedLetter;
      return matchQ && matchL;
    }).toList();

    return Scaffold(
      drawer: const AppDrawer(),
      appBar: AppBar(
        title: Text(AppStrings.t(context, 'appName')),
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
                  Image.asset('assets/images/maryam.jpg', height: 160, width: double.infinity, fit: BoxFit.cover, errorBuilder: (_, __, ___) => Container(height: 160, color: primaryLight, child: const Icon(Icons.favorite, size: 50, color: primary))),
                  Positioned(bottom: 0, left: 0, right: 0, child: Container(padding: const EdgeInsets.all(8), color: Colors.black54, child: const Text(stMaryVerse, textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)))),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: TextField(onChanged: (v) => setState(() => q = v), decoration: InputDecoration(hintText: AppStrings.t(context, 'search'), prefixIcon: const Icon(Icons.search), filled: true, fillColor: Colors.white)),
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
            child: list.isEmpty
                ? Center(child: Text(AppStrings.t(context, 'noRes')))
                : GridView.builder(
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
                              Expanded(child: ClipRRect(borderRadius: const BorderRadius.vertical(top: Radius.circular(14)), child: Image.network(m.imageUrl, width: double.infinity, fit: BoxFit.cover, errorBuilder: (_, __, ___) => Container(color: primaryLight, child: const Icon(Icons.medication, size: 45, color: primary))))),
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

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          Container(
            height: 230,
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [primary, primaryDark], begin: Alignment.topLeft, end: Alignment.bottomRight),
            ),
            child: SafeArea(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Image.asset('assets/images/maryam.jpg', height: 110, width: 150, fit: BoxFit.cover, errorBuilder: (_, __, ___) => Container(height: 110, width: 150, color: Colors.white24, child: const Icon(Icons.favorite, color: Colors.white, size: 50))),
                  ),
                  const SizedBox(height: 8),
                  const Text('Eng. Andro', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    child: Text(stMaryVerse, textAlign: TextAlign.center, style: TextStyle(color: Colors.white70, fontSize: 9)),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                ListTile(leading: const Icon(Icons.home, color: primary), title: Text(AppStrings.t(context, 'home')), onTap: () => Navigator.pop(context)),
                ListTile(leading: const Icon(Icons.settings, color: primary), title: Text(AppStrings.t(context, 'settings')), onTap: () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsScreen()));
                }),
                const Divider(),
                ListTile(leading: const Icon(Icons.chat, color: primary), title: Text(AppStrings.t(context, 'whatsapp')), onTap: () => launchUrl(Uri.parse(devWhatsApp), mode: LaunchMode.externalApplication)),
                ListTile(leading: const Icon(Icons.facebook, color: primary), title: Text(AppStrings.t(context, 'facebook')), onTap: () => launchUrl(Uri.parse(devFacebook), mode: LaunchMode.externalApplication)),
                const Divider(),
                ListTile(leading: const Icon(Icons.info_outline, color: primary), title: Text(AppStrings.t(context, 'about')), onTap: () {
                  Navigator.pop(context);
                  showAboutDialog(
                    context: context,
                    applicationName: 'Eng. Andro',
                    applicationVersion: '1.0.0',
                    applicationIcon: const Icon(Icons.medical_services, size: 50, color: primary),
                    children: const [
                      Text('صيدليتك الذكية'),
                      SizedBox(height: 8),
                      Text(devName),
                      Text(devEmail),
                      Text(devPhone),
                    ],
                  );
                }),
              ],
            ),
          ),
          Padding(padding: const EdgeInsets.all(12), child: Text('© ${DateTime.now().year} $devName', style: const TextStyle(fontSize: 11, color: Colors.grey))),
        ],
      ),
    );
  }
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<LocaleProvider>();
    return Scaffold(
      appBar: AppBar(title: Text(AppStrings.t(context, 'settings'))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('اللغة / Language', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ListTile(leading: const Icon(Icons.flag, color: primary), title: const Text('العربية'), trailing: provider.locale.languageCode == 'ar' ? const Icon(Icons.check_circle, color: primary) : null, onTap: () => provider.setLocale(const Locale('ar'))),
          ListTile(leading: const Icon(Icons.flag, color: primary), title: const Text('English'), trailing: provider.locale.languageCode == 'en' ? const Icon(Icons.check_circle, color: primary) : null, onTap: () => provider.setLocale(const Locale('en'))),
          ListTile(leading: const Icon(Icons.flag, color: primary), title: const Text('Français'), trailing: provider.locale.languageCode == 'fr' ? const Icon(Icons.check_circle, color: primary) : null, onTap: () => provider.setLocale(const Locale('fr'))),
          const Divider(),
          const Text('صورة العذراء', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          Padding(
            padding: const EdgeInsets.all(12),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset('assets/images/maryam.jpg', height: 160, width: double.infinity, fit: BoxFit.cover, errorBuilder: (_, __, ___) => Container(height: 160, color: primaryLight, child: const Icon(Icons.favorite, size: 70, color: primary))),
            ),
          ),
          const Divider(),
          ListTile(leading: const Icon(Icons.person, color: primary), title: const Text('المطور'), subtitle: const Text(devName)),
          ListTile(leading: const Icon(Icons.email, color: primary), title: const Text('البريد'), subtitle: const Text(devEmail)),
          ListTile(leading: const Icon(Icons.phone, color: primary), title: const Text('الموبايل'), subtitle: const Text(devPhone)),
          ListTile(leading: const Icon(Icons.verified, color: primary), title: const Text('الإصدار'), subtitle: const Text('1.0.0')),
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
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(
              m.imageUrl,
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(height: 180, color: primaryLight, child: const Icon(Icons.medication, size: 70, color: primary)),
            ),
          ),
          const SizedBox(height: 12),
          Text(m.nameAr, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          Text(m.nameEn, style: const TextStyle(color: Colors.grey)),
          Text('${m.price} ج.م', style: const TextStyle(fontSize: 18, color: primary, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Text('${AppStrings.t(context, 'usage')}: ${m.usage}', style: const TextStyle(fontSize: 14)),
          const SizedBox(height: 6),
          Text('${AppStrings.t(context, 'dosage')}: ${m.dosage}', style: const TextStyle(fontSize: 14)),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF25D366), foregroundColor: Colors.white),
            onPressed: () => launchUrl(Uri.parse('$devWhatsApp?text=استفسار عن ${m.nameAr}'), mode: LaunchMode.externalApplication),
            icon: const Icon(Icons.chat),
            label: Text(AppStrings.t(context, 'ask')),
          ),
        ],
      ),
    );
  }
}
