
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

const supabaseUrl = https://vmhtdmacreuotocihctn.supabase.co
;
const supabaseAnonKey = 'PASTE_YOUR_SUPABASE_ANON_KEY';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (!supabaseUrl.startsWith('PASTE_') &&
      !supabaseAnonKey.startsWith('PASTE_')) {
    await Supabase.initialize(url: supabaseUrl, anonKey: supabaseAnonKey);
  }
  runApp(const EhjezApp());
}

class EhjezApp extends StatelessWidget {
  const EhjezApp({super.key});

  @override
  Widget build(BuildContext context) {
    const gold = Color(0xFFD6AD60);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'احجز حلاقتك',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF101010),
        colorScheme: ColorScheme.fromSeed(
          seedColor: gold,
          brightness: Brightness.dark,
          surface: const Color(0xFF1B1B1B),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF101010),
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
        useMaterial3: true,
        fontFamily: 'Arial',
      ),
      home: const HomePage(),
    );
  }
}

class Salon {
  final String name;
  final String area;
  final String description;
  final String price;
  const Salon(this.name, this.area, this.description, this.price);
}

const salons = [
  Salon('صالون النخبة', 'المنصور، بغداد', 'حلاقة عصرية وعناية متكاملة', '١٠٬٠٠٠ د.ع'),
  Salon('صالون الأمراء', 'الكرادة، بغداد', 'قصّات كلاسيكية وحديثة', '٨٬٠٠٠ د.ع'),
  Salon('صالون VIP', 'زيونة، بغداد', 'حجز مواعيد وخدمات مميزة', '١٢٬٠٠٠ د.ع'),
];

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('احجز حلاقتك', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            tooltip: 'الحساب',
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AccountPage())),
            icon: const Icon(Icons.person_outline),
          ),
        ],
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                gradient: const LinearGradient(
                  colors: [Color(0xFF393024), Color(0xFF191613)],
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                ),
                border: Border.all(color: const Color(0xFFD6AD60).withOpacity(.35)),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('وقتك ثمين… احجز حلاقتك بسهولة', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text('اكتشف صالونات بغداد واختر الموعد المناسب لك.'),
                ],
              ),
            ),
            const SizedBox(height: 22),
            const Text('الصالونات المقترحة', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            for (final salon in salons)
              Card(
                color: const Color(0xFF1B1B1B),
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                  side: BorderSide(color: Colors.white.withOpacity(.06)),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(14),
                  leading: Container(
                    width: 54, height: 54,
                    decoration: BoxDecoration(color: const Color(0xFFD6AD60).withOpacity(.15), borderRadius: BorderRadius.circular(14)),
                    child: const Icon(Icons.content_cut, color: Color(0xFFD6AD60), size: 28),
                  ),
                  title: Text(salon.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text('${salon.area}\n${salon.description}\nالسعر يبدأ من ${salon.price}'),
                  ),
                  isThreeLine: true,
                  trailing: const Icon(Icons.chevron_left, color: Color(0xFFD6AD60)),
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SalonPage(salon: salon))),
                ),
              ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const OwnerPage())),
              icon: const Icon(Icons.storefront_outlined),
              label: const Text('أنت صاحب صالون؟ سجّل صالونك'),
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF191919),
        indicatorColor: const Color(0xFFD6AD60).withOpacity(.18),
        selectedIndex: 0,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'الرئيسية'),
          NavigationDestination(icon: Icon(Icons.calendar_month_outlined), label: 'حجوزاتي'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'حسابي'),
        ],
        onDestinationSelected: (i) {
          if (i == 1) Navigator.push(context, MaterialPageRoute(builder: (_) => const BookingsPage()));
          if (i == 2) Navigator.push(context, MaterialPageRoute(builder: (_) => const AccountPage()));
        },
      ),
    );
  }
}

class SalonPage extends StatelessWidget {
  final Salon salon;
  const SalonPage({super.key, required this.salon});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(salon.name)),
    body: Directionality(
      textDirection: TextDirection.rtl,
      child: ListView(padding: const EdgeInsets.all(20), children: [
        Container(height: 150, decoration: BoxDecoration(color: const Color(0xFF29231A), borderRadius: BorderRadius.circular(20)), child: const Icon(Icons.content_cut, size: 64, color: Color(0xFFD6AD60))),
        const SizedBox(height: 18),
        Text(salon.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        Text(salon.area, style: const TextStyle(color: Colors.white70)),
        const SizedBox(height: 12),
        Text(salon.description),
        const SizedBox(height: 22),
        const Text('الخدمات', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
        const ListTile(title: Text('حلاقة شعر'), subtitle: Text('٣٠ دقيقة'), trailing: Text('١٠٬٠٠٠ د.ع')),
        const ListTile(title: Text('تحديد اللحية'), subtitle: Text('١٥ دقيقة'), trailing: Text('٥٬٠٠٠ د.ع')),
        const SizedBox(height: 18),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: const Color(0xFFD6AD60), foregroundColor: Colors.black, padding: const EdgeInsets.all(15)),
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => BookingPage(salon: salon))),
          child: const Text('احجز موعداً', style: TextStyle(fontWeight: FontWeight.bold)),
        ),
      ]),
    ),
  );
}

class BookingPage extends StatefulWidget {
  final Salon salon;
  const BookingPage({super.key, required this.salon});
  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  DateTime date = DateTime.now().add(const Duration(days: 1));
  String time = '٥:٠٠ مساءً';
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('تأكيد الحجز')),
    body: Directionality(textDirection: TextDirection.rtl, child: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(widget.salon.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 20),
        const Text('اختر تاريخ الحجز'),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: () async {
            final picked = await showDatePicker(context: context, initialDate: date, firstDate: DateTime.now(), lastDate: DateTime.now().add(const Duration(days: 90)));
            if (picked != null) setState(() => date = picked);
          },
          icon: const Icon(Icons.calendar_today),
          label: Text('${date.year}/${date.month}/${date.day}'),
        ),
        const SizedBox(height: 18),
        const Text('اختر الوقت'),
        DropdownButtonFormField<String>(
          value: time,
          items: ['١:٠٠ ظهراً', '٣:٠٠ عصراً', '٥:٠٠ مساءً', '٧:٠٠ مساءً', '٩:٠٠ مساءً'].map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
          onChanged: (v) => setState(() => time = v ?? time),
        ),
        const Spacer(),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: const Color(0xFFD6AD60), foregroundColor: Colors.black, padding: const EdgeInsets.all(15)),
          onPressed: () => showDialog(context: context, builder: (_) => AlertDialog(
            title: const Text('واجهة تجريبية'),
            content: const Text('تم اختيار الموعد في النموذج. ربط الحجز بقاعدة البيانات سيُضاف بعد إدخال إعدادات Supabase.'),
            actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('حسناً'))],
          )),
          child: const Text('تأكيد الموعد'),
        ),
      ]),
    )),
  );
}

class BookingsPage extends StatelessWidget {
  const BookingsPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('حجوزاتي')), body: const Center(child: Text('لا توجد حجوزات حالياً', textDirection: TextDirection.rtl)));
}

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('الحساب')),
    body: Directionality(textDirection: TextDirection.rtl, child: ListView(padding: const EdgeInsets.all(20), children: [
      const Icon(Icons.account_circle_outlined, size: 76, color: Color(0xFFD6AD60)),
      const SizedBox(height: 12),
      const Center(child: Text('مرحباً بك في احجز حلاقتك', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
      const SizedBox(height: 20),
      ListTile(leading: const Icon(Icons.login), title: const Text('تسجيل الدخول'), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LoginPage()))),
      ListTile(leading: const Icon(Icons.store), title: const Text('تسجيل صالون جديد'), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const OwnerPage()))),
    ])),
  );
}

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});
  @override
  Widget build(BuildContext context) => const SimpleFormPage(title: 'تسجيل الدخول', fields: ['البريد الإلكتروني', 'كلمة المرور'], button: 'دخول');
}

class OwnerPage extends StatelessWidget {
  const OwnerPage({super.key});
  @override
  Widget build(BuildContext context) => const SimpleFormPage(title: 'تسجيل صالون جديد', fields: ['اسم الصالون', 'اسم المالك', 'رقم الهاتف', 'العنوان في بغداد'], button: 'إرسال طلب التسجيل');
}

class SimpleFormPage extends StatelessWidget {
  final String title;
  final List<String> fields;
  final String button;
  const SimpleFormPage({super.key, required this.title, required this.fields, required this.button});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(title)),
    body: Directionality(textDirection: TextDirection.rtl, child: ListView(padding: const EdgeInsets.all(20), children: [
      for (final field in fields) Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: TextField(
          obscureText: field.contains('كلمة المرور'),
          keyboardType: field.contains('البريد') ? TextInputType.emailAddress : TextInputType.text,
          decoration: InputDecoration(labelText: field, border: OutlineInputBorder(borderRadius: BorderRadius.circular(14))),
        ),
      ),
      FilledButton(
        style: FilledButton.styleFrom(backgroundColor: const Color(0xFFD6AD60), foregroundColor: Colors.black, padding: const EdgeInsets.all(15)),
        onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('هذه واجهة أولية؛ ربط الحسابات وقاعدة البيانات هو العمل التالي.'))),
        child: Text(button),
      ),
    ])),
  );
}
