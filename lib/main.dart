import 'package:flutter/material.dart';

void main() {
  runApp(const Porthilib/main.dartvaApp());
}
}
}

const navy = Color(0xFF101D35);
const royalBlue = Color(0xFF315BE8);
const teal = Color(0xFF20B995);
const pageBg = Color(0xFFF4F7FC);

class PorthivaApp extends StatelessWidget {
  const PorthivaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PORTHIVA',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: pageBg,
        colorScheme: ColorScheme.fromSeed(seedColor: royalBlue),
        fontFamily: 'Roboto',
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
  String selectedClass = '১০ম শ্রেণি';
  int selectedTab = 0;

  final classes = ['৬ষ্ঠ শ্রেণি', '৭ম শ্রেণি', '৮ম শ্রেণি', '৯ম শ্রেণি', '১০ম শ্রেণি'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: navy,
        foregroundColor: Colors.white,
        elevation: 0,
        titleSpacing: 20,
        title: const Row(
          children: [
            Icon(Icons.school_rounded, color: Color(0xFF42D5D0), size: 27),
            SizedBox(width: 9),
            Text('PORTHIVA',
                style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.2)),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'বিজ্ঞপ্তি',
            onPressed: () => _showMessage('এখনো কোনো নতুন বিজ্ঞপ্তি নেই।'),
            icon: const Icon(Icons.notifications_none_rounded),
          ),
          const SizedBox(width: 6),
        ],
      ),
      drawer: _buildDrawer(),
      body: selectedTab == 0 ? _homeBody() : _tabBody(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedTab,
        onDestinationSelected: (index) => setState(() => selectedTab = index),
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFE7EEFF),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'হোম'),
          NavigationDestination(icon: Icon(Icons.menu_book_outlined), selectedIcon: Icon(Icons.menu_book), label: 'পড়াশোনা'),
          NavigationDestination(icon: Icon(Icons.assignment_outlined), selectedIcon: Icon(Icons.assignment), label: 'পরীক্ষা'),
          NavigationDestination(icon: Icon(Icons.bar_chart_outlined), selectedIcon: Icon(Icons.bar_chart), label: 'ফলাফল'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'প্রোফাইল'),
        ],
      ),
    );
  }

  Widget _homeBody() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 28),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [navy, Color(0xFF1E438A)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(22),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('স্বাগতম!', style: TextStyle(color: Colors.white70, fontSize: 15)),
              SizedBox(height: 5),
              Text('আজ নতুন কিছু শেখা হোক',
                  style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
              SizedBox(height: 8),
              Text('LEARN • GROW • SUCCEED',
                  style: TextStyle(color: Color(0xFF72E5D2), letterSpacing: 1.1, fontSize: 11, fontWeight: FontWeight.w700)),
            ],
          ),
        ),
        const SizedBox(height: 20),
        _sectionTitle('তোমার শ্রেণি নির্বাচন করো'),
        const SizedBox(height: 9),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: const Color(0xFFDCE5F5)),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: selectedClass,
              isExpanded: true,
              icon: const Icon(Icons.keyboard_arrow_down_rounded),
              items: classes.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
              onChanged: (value) {
                if (value != null) setState(() => selectedClass = value);
              },
            ),
          ),
        ),
        const SizedBox(height: 22),
        _sectionTitle('শেখা শুরু করো'),
        const SizedBox(height: 12),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.22,
          children: [
            _featureCard('বই ও অধ্যায়', 'পাঠ্যবইয়ের বিষয়বস্তু', Icons.menu_book_rounded, royalBlue,
                () => _showMessage('$selectedClass-এর বই ও অধ্যায়ের বিভাগ নির্বাচিত হয়েছে।')),
            _featureCard('অনলাইন পরীক্ষা', 'নিজের প্রস্তুতি যাচাই', Icons.fact_check_rounded, teal,
                () => _showMessage('অনলাইন পরীক্ষার বিভাগ শিগগিরই যুক্ত হবে।')),
            _featureCard('বোর্ড প্রশ্ন ও সমাধান', 'অনুশীলন ও প্রস্তুতি', Icons.description_rounded, const Color(0xFF7952D8),
                () => _showMessage('বোর্ড প্রশ্নের বিভাগ শিগগিরই যুক্ত হবে।')),
            _featureCard('পড়াশোনার অগ্রগতি', 'নিজের শেখার হিসাব', Icons.trending_up_rounded, const Color(0xFFE99A20),
                () => _showMessage('তোমার অগ্রগতির তথ্য এখানে দেখা যাবে।')),
          ],
        ),
        const SizedBox(height: 22),
        _sectionTitle('আজকের লক্ষ্য'),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.all(17),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFE5EAF3)),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.flag_rounded, color: teal),
                  SizedBox(width: 9),
                  Text('আজ অন্তত ১টি অধ্যায় পড়ো',
                      style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                ],
              ),
              SizedBox(height: 14),
              ClipRRect(
                borderRadius: BorderRadius.all(Radius.circular(20)),
                child: LinearProgressIndicator(
                  value: 0,
                  minHeight: 9,
                  backgroundColor: Color(0xFFE8EDF5),
                  valueColor: AlwaysStoppedAnimation(teal),
                ),
              ),
              SizedBox(height: 8),
              Text('০ / ১ অধ্যায় সম্পন্ন', style: TextStyle(color: Colors.black54, fontSize: 12)),
            ],
          ),
        ),
        const SizedBox(height: 18),
        const Center(
          child: Text('PORTHIVA  •  স্মার্টভাবে শিখি, এগিয়ে যাই',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black45, fontSize: 11)),
        ),
      ],
    );
  }

  Widget _featureCard(String title, String subtitle, IconData icon, Color color, VoidCallback onTap) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFE5EAF3)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 43,
                height: 43,
                decoration: BoxDecoration(color: color.withOpacity(.12), borderRadius: BorderRadius.circular(13)),
                child: Icon(icon, color: color, size: 25),
              ),
              const Spacer(),
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              const SizedBox(height: 4),
              Text(subtitle, style: const TextStyle(color: Colors.black54, fontSize: 11)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) => Text(
        title,
        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: navy),
      );

  Widget _tabBody() {
    final titles = ['হোম', 'পড়াশোনা', 'পরীক্ষা', 'ফলাফল', 'প্রোফাইল'];
    final messages = [
      '',
      'এখানে শ্রেণি ও বিষয় অনুযায়ী বই এবং অধ্যায় সাজানো হবে।',
      'এখানে MCQ ও মডেল টেস্ট দেওয়া যাবে।',
      'এখানে পরীক্ষার নম্বর ও অগ্রগতি দেখা যাবে।',
      'এখানে শিক্ষার্থীর ব্যক্তিগত তথ্য ও সেটিংস থাকবে।',
    ];
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.construction_rounded, size: 48, color: royalBlue),
            const SizedBox(height: 14),
            Text(titles[selectedTab], style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: navy)),
            const SizedBox(height: 8),
            Text(messages[selectedTab], textAlign: TextAlign.center, style: const TextStyle(color: Colors.black54, height: 1.5)),
            const SizedBox(height: 18),
            const Text('এই বিভাগটি পরবর্তী ধাপে তৈরি করা হবে।', style: TextStyle(color: royalBlue, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(20, 55, 20, 22),
            color: navy,
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.school_rounded, color: Color(0xFF42D5D0), size: 35),
                SizedBox(height: 10),
                Text('PORTHIVA', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900, letterSpacing: 1)),
                Text('LEARN • GROW • SUCCEED', style: TextStyle(color: Colors.white70, fontSize: 10)),
              ],
            ),
          ),
          ListTile(leading: const Icon(Icons.home_outlined), title: const Text('হোম'), onTap: () { setState(() => selectedTab = 0); Navigator.pop(context); }),
          ListTile(leading: const Icon(Icons.menu_book_outlined), title: const Text('পড়াশোনা'), onTap: () { setState(() => selectedTab = 1); Navigator.pop(context); }),
          ListTile(leading: const Icon(Icons.info_outline), title: const Text('অ্যাপ সম্পর্কে'), onTap: () { Navigator.pop(context); _showMessage('PORTHIVA — ৬ষ্ঠ থেকে ১০ম শ্রেণির শিক্ষার্থীদের জন্য একটি শিক্ষামূলক অ্যাপ।'); }),
        ],
      ),
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }
}
