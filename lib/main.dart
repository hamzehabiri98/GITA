import 'package:flutter/material.dart';

void main() => runApp(const GitaApp());

const Color navy = Color(0xFF173B5E);
const Color sky = Color(0xFF56C5E8);
const Color pink = Color(0xFFFF78A8);
const Color yellow = Color(0xFFFFC94A);
const Color mint = Color(0xFF72D5B0);
const Color lilac = Color(0xFFAA91E8);

class GitaApp extends StatelessWidget {
  const GitaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GITA | گیتا',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(seedColor: sky, brightness: Brightness.light),
        scaffoldBackgroundColor: const Color(0xFFFFF9F1),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFFFF9F1),
          foregroundColor: navy,
          centerTitle: true,
          elevation: 0,
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int stars = 0;
  int selectedTab = 0;

  void earnStar() => setState(() => stars++);

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: SafeArea(
          child: selectedTab == 0
              ? _home()
              : selectedTab == 1
                  ? DiscoverPage(onStar: earnStar)
                  : ParentGatePage(),
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: selectedTab,
          onDestinationSelected: (v) => setState(() => selectedTab = v),
          backgroundColor: Colors.white,
          indicatorColor: const Color(0xFFDDF5FF),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home_rounded), label: 'خانه'),
            NavigationDestination(icon: Icon(Icons.explore_rounded), label: 'کشف دنیا'),
            NavigationDestination(icon: Icon(Icons.family_restroom_rounded), label: 'والدین'),
          ],
        ),
      ),
    );
  }

  Widget _home() {
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
          sliver: SliverList.list(children: [
            Row(
              children: [
                const Expanded(child: Text('سلام گیتا! 🌸', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900, color: navy))),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22)),
                  child: Row(children: [const Icon(Icons.star_rounded, color: yellow), const SizedBox(width: 4), Text('$stars', style: const TextStyle(fontWeight: FontWeight.bold, color: navy))]),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              height: 190,
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFFBDEEFF), Color(0xFFE7F8FF), Color(0xFFFFE6EF)], begin: Alignment.topLeft, end: Alignment.bottomRight),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Stack(children: [
                Positioned(right: 16, top: 10, child: _bubble('☁️', 35)),
                Positioned(left: 18, top: 20, child: _bubble('🦋', 31)),
                Positioned(left: 18, bottom: 12, child: _bubble('🌼', 34)),
                Positioned(right: 18, bottom: 8, child: _bubble('🌈', 50)),
                Align(
                  alignment: Alignment.center,
                  child: Row(
                    children: [
                      const Expanded(child: Padding(
                        padding: EdgeInsets.only(right: 20),
                        child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text('با گیتا', style: TextStyle(fontSize: 29, fontWeight: FontWeight.w900, color: navy)),
                          SizedBox(height: 5),
                          Text('بازی کن، یاد بگیر و دنیا را کشف کن!', style: TextStyle(fontSize: 13, color: navy, height: 1.5)),
                        ]),
                      )),
                      const Padding(
                        padding: EdgeInsets.only(left: 20),
                        child: CurlyGita(size: 112),
                      ),
                    ],
                  ),
                ),
              ]),
            ),
            const SizedBox(height: 22),
            const Text('دوست داری امروز چی یاد بگیری؟', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w900, color: navy)),
            const SizedBox(height: 13),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.22,
              children: [
                CategoryCard(title: 'حروف فارسی', subtitle: 'الف تا ی', emoji: 'ا', color: const Color(0xFFFFE6C7), onTap: () => _open(LetterPage(persian: true, onStar: earnStar))),
                CategoryCard(title: 'English ABC', subtitle: 'A to Z', emoji: 'A', color: const Color(0xFFDDEEFF), onTap: () => _open(LetterPage(persian: false, onStar: earnStar))),
                CategoryCard(title: 'عددها', subtitle: 'بشمار و بازی کن', emoji: '🔢', color: const Color(0xFFE2F7EC), onTap: () => _open(NumberPage(onStar: earnStar))),
                CategoryCard(title: 'حیوانات', subtitle: 'دوستان کوچولو', emoji: '🦁', color: const Color(0xFFF0E8FF), onTap: () => _open(AnimalsPage(onStar: earnStar))),
                CategoryCard(title: 'رنگ‌ها و شکل‌ها', subtitle: 'دنیای رنگی', emoji: '🎨', color: const Color(0xFFFFE4EF), onTap: () => _open(ColorsPage(onStar: earnStar))),
                CategoryCard(title: 'قصه و شعر', subtitle: 'وقت قصه', emoji: '📖', color: const Color(0xFFE1F6FA), onTap: () => _open(StoryPage())),
              ],
            ),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: const Color(0xFFFFF0C9), borderRadius: BorderRadius.circular(22)),
              child: const Row(children: [
                Text('💛', style: TextStyle(fontSize: 34)),
                SizedBox(width: 12),
                Expanded(child: Text('هر روز یک کشف تازه!\nبا زمان‌های کوتاه و شاد یاد بگیر.', style: TextStyle(color: navy, fontWeight: FontWeight.w700, height: 1.5))),
              ]),
            ),
          ]),
        ),
      ],
    );
  }

  Widget _bubble(String e, double s) => Text(e, style: TextStyle(fontSize: s));
  void _open(Widget page) => Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
}

class CurlyGita extends StatelessWidget {
  final double size;
  const CurlyGita({super.key, this.size = 120});
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size, height: size,
      child: Stack(alignment: Alignment.center, children: [
        for (int i = 0; i < 13; i++)
          Positioned(
            top: 5 + (i % 4) * 5,
            left: 10 + i * (size - 25) / 13,
            child: Container(width: size * .19, height: size * .20,
              decoration: BoxDecoration(color: i.isEven ? const Color(0xFF75452F) : const Color(0xFF965A3C), shape: BoxShape.circle)),
          ),
        Positioned(
          top: size * .22,
          child: Container(
            width: size * .72, height: size * .70,
            decoration: BoxDecoration(color: const Color(0xFFFFD1B7), borderRadius: BorderRadius.circular(size * .34), border: Border.all(color: const Color(0xFF75452F), width: 3)),
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              SizedBox(height: size * .12),
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                _eye(), SizedBox(width: size * .12), _eye(),
              ]),
              SizedBox(height: size * .10),
              Container(width: size * .22, height: size * .09, decoration: const BoxDecoration(color: Color(0xFFDD6681), borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)))),
            ]),
          ),
        ),
        Positioned(top: size * .12, right: size * .13, child: Transform.rotate(angle: .45, child: Container(width: size * .18, height: size * .12, decoration: BoxDecoration(color: pink, borderRadius: BorderRadius.circular(8))))),
      ]),
    );
  }
  Widget _eye() => Container(width: size * .095, height: size * .13, decoration: const BoxDecoration(color: Color(0xFF553526), shape: BoxShape.circle));
}

class CategoryCard extends StatelessWidget {
  final String title, subtitle, emoji;
  final Color color;
  final VoidCallback onTap;
  const CategoryCard({super.key, required this.title, required this.subtitle, required this.emoji, required this.color, required this.onTap});
  @override
  Widget build(BuildContext context) => Material(
    color: color, borderRadius: BorderRadius.circular(23),
    child: InkWell(
      borderRadius: BorderRadius.circular(23), onTap: onTap,
      child: Padding(padding: const EdgeInsets.all(13), child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text(emoji, style: TextStyle(fontSize: emoji.length > 2 ? 30 : 39, fontWeight: FontWeight.w900, color: navy)),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w900, color: navy)),
          Text(subtitle, style: TextStyle(fontSize: 11, color: navy.withOpacity(.72))),
        ]),
      ])),
    ),
  );
}

class SimplePage extends StatelessWidget {
  final String title;
  final Widget child;
  const SimplePage({super.key, required this.title, required this.child});
  @override
  Widget build(BuildContext context) => Directionality(
    textDirection: TextDirection.rtl,
    child: Scaffold(
      appBar: AppBar(title: Text(title, style: const TextStyle(fontWeight: FontWeight.w900))),
      body: SafeArea(child: child),
    ),
  );
}

class LetterPage extends StatefulWidget {
  final bool persian;
  final VoidCallback onStar;
  const LetterPage({super.key, required this.persian, required this.onStar});
  @override
  State<LetterPage> createState() => _LetterPageState();
}
class _LetterPageState extends State<LetterPage> {
  int index = 0;
  late final List<String> letters = widget.persian
      ? ['آ','ا','ب','پ','ت','ث','ج','چ','ح','خ','د','ر','ز','س','ش','ف','ک','گ','م','ن','و','ه','ی']
      : 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'.split('');
  final List<String> examplesFa = ['آب','انار','باد','پروانه','توپ','سیب'];
  final List<String> examplesEn = ['Apple','Ball','Cat','Dog','Egg','Fish'];
  @override
  Widget build(BuildContext context) {
    final letter = letters[index];
    final examples = widget.persian ? examplesFa : examplesEn;
    final example = examples[index % examples.length];
    return SimplePage(title: widget.persian ? 'حروف فارسی' : 'English Alphabet', child: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(children: [
        const SizedBox(height: 15),
        Text(widget.persian ? 'با هم یاد بگیریم' : 'Let’s learn together!', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: navy)),
        const Spacer(),
        Container(width: 230, height: 230, decoration: BoxDecoration(color: const Color(0xFFE5F5FF), borderRadius: BorderRadius.circular(35)),
          child: Center(child: Text(letter, style: const TextStyle(fontSize: 125, fontWeight: FontWeight.w900, color: Color(0xFF477CB7))))),
        const SizedBox(height: 20),
        Text(example, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: navy)),
        const SizedBox(height: 8),
        const Text('به حرف نگاه کن و با صدای بلند تکرار کن!', style: TextStyle(color: navy)),
        const Spacer(),
        Row(children: [
          Expanded(child: FilledButton.tonal(onPressed: index > 0 ? () => setState(() => index--) : null, child: const Text('قبلی'))),
          const SizedBox(width: 12),
          Expanded(child: FilledButton(onPressed: () { widget.onStar(); setState(() => index = (index + 1) % letters.length); }, child: const Text('بعدی ⭐'))),
        ]),
      ]),
    ));
  }
}

class NumberPage extends StatefulWidget {
  final VoidCallback onStar;
  const NumberPage({super.key, required this.onStar});
  @override
  State<NumberPage> createState() => _NumberPageState();
}
class _NumberPageState extends State<NumberPage> {
  int n = 1;
  @override
  Widget build(BuildContext context) => SimplePage(title: 'عددها', child: Padding(
    padding: const EdgeInsets.all(24),
    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      const Text('چند تا شکل می‌بینی؟', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: navy)),
      const SizedBox(height: 24),
      Container(width: 250, height: 250, decoration: BoxDecoration(color: const Color(0xFFE5F7EF), borderRadius: BorderRadius.circular(35)),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text(List.filled(n, '🐥').join(' '), textAlign: TextAlign.center, style: const TextStyle(fontSize: 35)),
          const SizedBox(height: 15),
          Text('$n', style: const TextStyle(fontSize: 75, color: navy, fontWeight: FontWeight.w900)),
        ])),
      const SizedBox(height: 24),
      Wrap(spacing: 10, children: List.generate(5, (i) => ChoiceChip(label: Text('${i+1}'), selected: n == i+1, onSelected: (_) => setState(() => n = i+1)))),
      const SizedBox(height: 22),
      FilledButton.icon(onPressed: () { widget.onStar(); ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('آفرین! یک ستاره گرفتی ⭐'))); }, icon: const Icon(Icons.star), label: const Text('آفرین!')),
    ]),
  ));
}

class AnimalsPage extends StatefulWidget {
  final VoidCallback onStar;
  const AnimalsPage({super.key, required this.onStar});
  @override
  State<AnimalsPage> createState() => _AnimalsPageState();
}
class _AnimalsPageState extends State<AnimalsPage> {
  final animals = const [('🐱','گربه'),('🐶','سگ'),('🦁','شیر'),('🐘','فیل'),('🦒','زرافه'),('🐼','پاندا'),('🐰','خرگوش'),('🐸','قورباغه')];
  @override
  Widget build(BuildContext context) => SimplePage(title: 'دوستان حیوان', child: GridView.count(
    padding: const EdgeInsets.all(18), crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12,
    children: animals.map((a) => InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: () { widget.onStar(); showDialog(context: context, builder: (_) => AlertDialog(title: Text(a.$1, textAlign: TextAlign.center, style: const TextStyle(fontSize: 55)), content: Text('این ${a.$2} است! آفرین که پیدایش کردی.', textAlign: TextAlign.center), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('باشه'))])); },
      child: Container(decoration: BoxDecoration(color: const Color(0xFFEAF6FF), borderRadius: BorderRadius.circular(24)), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Text(a.$1, style: const TextStyle(fontSize: 55)), const SizedBox(height: 8), Text(a.$2, style: const TextStyle(fontWeight: FontWeight.bold, color: navy))])),
    )).toList(),
  ));
}

class ColorsPage extends StatefulWidget {
  final VoidCallback onStar;
  const ColorsPage({super.key, required this.onStar});
  @override
  State<ColorsPage> createState() => _ColorsPageState();
}
class _ColorsPageState extends State<ColorsPage> {
  final colors = const [('قرمز',Colors.red),('آبی',Colors.blue),('زرد',yellow),('سبز',Colors.green),('بنفش',lilac),('صورتی',pink)];
  @override
  Widget build(BuildContext context) => SimplePage(title: 'رنگ‌ها و شکل‌ها', child: GridView.count(
    padding: const EdgeInsets.all(20), crossAxisCount: 2, crossAxisSpacing: 14, mainAxisSpacing: 14,
    children: colors.map((c) => InkWell(onTap: () { widget.onStar(); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('آفرین! این رنگ ${c.$1} است.'))); },
      child: Container(decoration: BoxDecoration(color: c.$2, borderRadius: BorderRadius.circular(25)), child: Center(child: Text(c.$1, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.white)))))).toList(),
  ));
}

class StoryPage extends StatelessWidget {
  const StoryPage({super.key});
  @override
  Widget build(BuildContext context) => SimplePage(title: 'قصه کوچولوها', child: Padding(
    padding: const EdgeInsets.all(22),
    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      const Text('🐰 🌙 ⭐', style: TextStyle(fontSize: 58)),
      const SizedBox(height: 20),
      const Text('خرگوش کوچولو و ماه', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: navy)),
      const SizedBox(height: 16),
      const Text('یک شب آرام، خرگوش کوچولو به آسمان نگاه کرد.\\nماه را دید که مثل یک چراغ مهربان می‌درخشید.\\nخرگوش لبخند زد و گفت: شب بخیر، ماه قشنگ!', textAlign: TextAlign.center, style: TextStyle(fontSize: 18, height: 1.9, color: navy)),
      const SizedBox(height: 25),
      FilledButton.icon(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('صدای قصه در نسخه بعدی اضافه می‌شود.'))), icon: const Icon(Icons.volume_up_rounded), label: const Text('شنیدن قصه')),
    ]),
  ));
}

class DiscoverPage extends StatelessWidget {
  final VoidCallback onStar;
  const DiscoverPage({super.key, required this.onStar});
  @override
  Widget build(BuildContext context) => Directionality(textDirection: TextDirection.rtl, child: Scaffold(
    appBar: AppBar(title: const Text('دنیای اطراف')),
    body: ListView(padding: const EdgeInsets.all(18), children: const [
      Text('بیا با هم چیزهای تازه کشف کنیم!', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: navy)),
      SizedBox(height: 16),
      DiscoverTile(emoji: '🍎', title: 'میوه‌ها', detail: 'سیب، موز، پرتقال و توت‌فرنگی'),
      DiscoverTile(emoji: '🚗', title: 'وسایل نقلیه', detail: 'ماشین، قطار، هواپیما و کشتی'),
      DiscoverTile(emoji: '🌳', title: 'طبیعت', detail: 'درخت، گل، باران و رنگین‌کمان'),
      DiscoverTile(emoji: '🏠', title: 'خانه و خانواده', detail: 'اتاق‌ها و وسایل خانه'),
    ]),
  ));
}
class DiscoverTile extends StatelessWidget {
  final String emoji, title, detail;
  const DiscoverTile({super.key, required this.emoji, required this.title, required this.detail});
  @override
  Widget build(BuildContext context) => Container(margin: const EdgeInsets.only(bottom: 12), padding: const EdgeInsets.all(17), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)), child: Row(children: [Text(emoji, style: const TextStyle(fontSize: 38)), const SizedBox(width: 15), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontWeight: FontWeight.w900, color: navy, fontSize: 17)), Text(detail, style: const TextStyle(color: Colors.blueGrey))]))]));
}

class ParentGatePage extends StatefulWidget {
  const ParentGatePage({super.key});
  @override
  State<ParentGatePage> createState() => _ParentGatePageState();
}
class _ParentGatePageState extends State<ParentGatePage> {
  bool unlocked = false;
  @override
  Widget build(BuildContext context) => Directionality(textDirection: TextDirection.rtl, child: Scaffold(
    appBar: AppBar(title: const Text('بخش والدین')),
    body: Center(child: Padding(padding: const EdgeInsets.all(25), child: unlocked ? Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      const Icon(Icons.family_restroom_rounded, size: 65, color: mint),
      const SizedBox(height: 15),
      const Text('خوش آمدید!', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: navy)),
      const SizedBox(height: 12),
      const Text('در نسخه نخست، این بخش نمایشی است. تنظیم زمان استفاده، گزارش پیشرفت و تنظیمات کودک در مرحله بعد تکمیل می‌شود.', textAlign: TextAlign.center, style: TextStyle(height: 1.7, color: navy)),
      const SizedBox(height: 20),
      OutlinedButton(onPressed: () => setState(() => unlocked = false), child: const Text('قفل کردن')),
    ] : Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      const Text('🔒', style: TextStyle(fontSize: 65)),
      const SizedBox(height: 15),
      const Text('این قسمت برای بزرگ‌ترهاست', style: TextStyle(fontSize: 21, fontWeight: FontWeight.w900, color: navy)),
      const SizedBox(height: 12),
      const Text('برای ورود، پاسخ سؤال را انتخاب کنید:', style: TextStyle(color: navy)),
      const SizedBox(height: 15),
      FilledButton(onPressed: () => setState(() => unlocked = true), child: const Text('۵ + ۲ = ۷')),
    ]))),
  ));
}
