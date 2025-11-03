import 'package:flutter/material.dart';
import 'page5.dart';
import 'page6.dart';
import 'page7.dart';
import 'page8.dart';

void main() {
  runApp(const Page4());
}

class Page4 extends StatefulWidget {
  const Page4({super.key});

  @override
  State<Page4> createState() => _Page4State();
}

class _Page4State extends State<Page4> {

  Widget bulidEnglishContent(BuildContext context) {
  return Center(child: Text("Engilsh"));
}

Widget bulidPhilosophyContent(BuildContext context) {
  return Center(child: Text("Philosophy"));
}
  bool isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: isDarkMode ? ThemeData.dark() : ThemeData.light(),
      home: DefaultTabController(
        length: 5,
        child: HomePage(
          isDarkMode: isDarkMode,
          onToggleTheme: () {
            setState(() {
              isDarkMode = !isDarkMode;
            });
          },
        ),
      ),
    );
  }
}



class HomePage extends StatelessWidget {
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  const HomePage({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  final List<Map<String, String>> readingNowBooks = const [
    {
      'image': 'images/التنين-الأخير.webp',
      'title': 'التنين الأخير',
      'progress': '300 EGP',
    },
    {
      'image': 'images/قربان-آل-يونس.webp',
      'title': 'قربان آل يونس',
      'progress': '400 EGP',
    },
    {
      'image': 'images/سلسلة-ممالك-السماء-1-خازن-بابليون.webp',
      'title': 'خازن بابليون',
      'progress': '600 EGP',
    },
    {'image': 'images/الخادمة.webp', 'title': 'الخادمة', 'progress': '300 EGP'},
    {
      'image': 'images/آلهة-صغيرة-جريحة.webp',
      'title': 'آلهة صغيرة جريحة',
      'progress': '250 EGP',
    },
    {
      'image': 'images/فنون-التهكير-الذهـني-رحلة-داخل-العقل-البشري.webp',
      'title': 'فنون التهكير الذهـني',
      'progress': '500 EGP',
    },
  ];

  final List<Map<String, String>> curatedBooks = const [
    {
      'image': 'images/واحة-اليعقوب.webp',
      'title': 'واحةاليعقوب',
      'progress': '450 EGP',
    },
    {'image': 'images/آرلا.webp', 'title': 'آرلا', 'progress': '220 EGP'},
    {
      'image': 'images/كش-ملك-2-الثالوث.webp',
      'title': 'كش ملك 2 الثالوث',
      'progress': '400 EGP',
    },
    {
      'image': 'images/كش-ملك-3-السامري.webp',
      'title': 'كش ملك 3 السامري',
      'progress': '500 EGP',
    },
    {
      'image': 'images/عودة-القمر-الأسود-ليليث.webp',
      'title': 'عودة القمر الأسود ليليث',
      'progress': '700 EGP',
    },
    {
      'image': 'images/علاقة-ثنائية-الأبعاد.webp',
      'title': 'علاقة ثنائية الأبعاد',
      'progress': '270 EGP',
    },
    {
      'image': 'images/الاهتمام-مبيطلبش.webp',
      'title': 'الاهتمام مبيطلبش',
      'progress': '500 EGP',
    },
    {
      'image': 'images/أنا-وطفلي-والنوم-الهادئ.webp',
      'title': 'أنا وطفلي والنوم الهادئ',
      'progress': '380 EGP',
    },
    {
      'image': 'images/استمتع-كل-يوم.webp',
      'title': 'استمتع كل يوم',
      'progress': '229 EGP',
    },
    {
      'image': 'images/لولا-المنازل-الفاصلة.webp',
      'title': 'لولا المنازل الفاصلة',
      'progress': '300 EGP',
    },
    {
      'image': 'images/لعنة-روينة.webp',
      'title': 'لعنة روينة',
      'progress': '267 EGP',
    },
    {
      'image': 'images/بلاد-الفانيليا.webp',
      'title': 'بلاد الفانيليا',
      'progress': '330 EGP',
    },
  ];
  final List<Map<String, String>> englishBooks = const [
    {
      'title': 'pride and prejudice',
      'image':
          'images/pride-and-prejudice-5-53666-250x375-webp.webp',
      'progress': '560 EGP',},
    {
      'title': 'Jane Eyre',
      'image':
          'images/jane-eyre-5-53667-250x375-webp.webp',
      'progress': '550 EGP',
    },
    {
      'title': 'Moby Dick',
      'image':
          'images/moby-dick-the-whale-53662-250x375-webp.webp',
      'progress': '500 EGP',
    },
    {
      'title': 'Gone with the wind',
      'image':
          'images/gone-with-the-wind-3-53659-250x375-webp.webp',
      'progress': '400 EGP',
    },
    {
      'title': 'Animal Farm',
      'image':
          'images/animal-farm-8-53651-250x375-webp.webp',
      'progress': '300 EGP',
    },
    {
      'title': 'Don’t Be Too Nice',
      'image': 'images/71g2ednj0JL.jpg',
      'progress': '550 EGP',
    },
  ];

  final List<Map<String, String>> philosophyBooks = const [
    {
      'title': 'Rule of Wolves',
      'image':
          'images/rule-of-wolves-50278-250x375-webp.webp',
      'progress': '200 EGP',
    },
    {
      'title': 'Emma',
      'image':
          'images/emma-5-53664-250x375-webp.webp',
      'progress': '450 EGP',
    },
    {
      'title': 'Malice',
      'image':
          'images/malice-50020-250x375-webp.webp',
      'progress': '300 EGP',
    },
    {
      'title': 'Liar\'s Beach',
      'image':
          'images/liars-beach-50268-250x375-webp.webp',
      'progress': '500 EGP',
    },
    {
      'title': '101Memories101',
      'image':
          'images/101memories101lessons-48882-250x375-webp.webp',
      'progress': '250 EGP%',
    },
    {
      'title': 'Night Angel ',
      'image':
          'images/night-angel-nemesis-49978-250x375-webp.webp',
      'progress': '600 EGP',
    },
    {
      'title': 'Once Upon A Dream',
      'image':
          'images/once-upon-a-dream-a-twisted-tale-46665-250x375-webp.webp',
      'progress': '400 EGP',
    },
    {
      'title': 'As Old as Time',
      'image':
          'images/as-old-as-time-a-twisted-tale-46662-250x375-webp.webp',
      'progress': '350 EGP',
    },
    {
      'title': 'Tales from the Cafe ',
      'image':
          'images/tales-from-the-cafe-44747-250x375-webp.webp',
      'progress': '550 EGP',
    },
    {
      'title': 'The Last Don',
      'image':
          'images/the-last-don-44310-250x375-webp.webp',
      'progress': '700 EGP',
    },
    {
      'title': 'Reflection',
      'image':
          'images/reflection-a-twisted-tale-43916-250x375-webp.webp',
      'progress': '600 EGP',
    },
    {
      'title': 'Part of Your World',
      'image':
          'images/part-of-your-world-a-twisted-tale-43917-250x375-webp.webp',
      'progress': '750 EGP',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: isDarkMode ? Colors.grey[900] : const Color(0xFFFDF6F0),
      appBar: AppBar(
        backgroundColor:
            isDarkMode ? Colors.grey[850] : const Color(0xFFEAD7C4),
        title: const TabBar(
          indicatorColor: Colors.brown,
          labelColor: Colors.brown,
          unselectedLabelColor: Colors.grey,
          tabs: [
            Tab(text: "Novel"),
            Tab(text: "English"),
            Tab(text: "philosophy"),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: onToggleTheme,
          ),
        ],
      ),
      body: TabBarView(
        children: [
          buildMainContent(context),
          buildEnglishCenter(context),
          buildPhilosophyCenter(context),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.brown,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.library_books),
            label: 'Library',
          ),
        ],
      ),
    );
  }

  Widget buildMainContent(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Best Seller',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 260,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: readingNowBooks.length,
                separatorBuilder: (context, index) => const SizedBox(width: 16),
                itemBuilder: (context, index) {
                  final book = readingNowBooks[index];
                  return BookItem(
                    imageUrl: book['image']!,
                    title: book['title']!,
                    progress: book['progress']!,
                    imageHeight: 170,
                    imageWidth: 120,
                    isDark: isDarkMode,
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Curated For You',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.6,
              children:
                  curatedBooks.map((book) {
                    return BookItem(
                      imageUrl: book['image']!,
                      title: book['title']!,
                      progress: book['progress']!,
                      imageHeight: 200,
                      imageWidth: 150,
                      isDark: isDarkMode,
                    );
                  }).toList(),
            ),
          ],
        ),
      ),
    );
  }
  
  buildEnglishCenter(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Best Seller',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 260,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: englishBooks.length,
                separatorBuilder: (context, index) => const SizedBox(width: 16),
                itemBuilder: (context, index) {
                  final book = englishBooks[index];
                  return BookItem(
                    imageUrl: book['image']!,
                    title: book['title']!,
                    progress: book['progress']!,
                    imageHeight: 170,
                    imageWidth: 120,
                    isDark: isDarkMode,
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Curated For You',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.6,
              children:
                  philosophyBooks.map((book) {
                    return BookItem(
                      imageUrl: book['image']!,
                      title: book['title']!,
                      progress: book['progress']!,
                      imageHeight: 200,
                      imageWidth: 150,
                      isDark: isDarkMode,
                    );
                  }).toList(),
            ),
          ],
        ),
      ),
    );
  }
  
  buildPhilosophyCenter(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Best Seller',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 260,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: readingNowBooks.length,
                separatorBuilder: (context, index) => const SizedBox(width: 16),
                itemBuilder: (context, index) {
                  final book = readingNowBooks[index];
                  return BookItem(
                    imageUrl: book['image']!,
                    title: book['title']!,
                    progress: book['progress']!,
                    imageHeight: 170,
                    imageWidth: 120,
                    isDark: isDarkMode,
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Curated For You',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.6,
              children:
                  curatedBooks.map((book) {
                    return BookItem(
                      imageUrl: book['image']!,
                      title: book['title']!,
                      progress: book['progress']!,
                      imageHeight: 200,
                      imageWidth: 150,
                      isDark: isDarkMode,
                    );
                  }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class BookItem extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String progress;
  final double imageHeight;
  final double imageWidth;
  final bool isDark;

  const BookItem({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.progress,
    required this.imageHeight,
    required this.imageWidth,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: isDark ? Colors.grey[800] : Colors.brown[50],
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color:
                isDark
                    ? Colors.black54
                    : const Color.fromRGBO(158, 158, 158, 0.4),
            spreadRadius: 2,
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () {
              if (imageUrl == 'images/التنين-الأخير.webp') {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Page5()),
                );
              } else if (imageUrl == 'images/قربان-آل-يونس.webp') {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Page6()),
                );
              } else if (imageUrl == 'images/واحة-اليعقوب.webp') {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Page7()),
                );
              } else if (imageUrl == 'images/آرلا.webp') {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Page8()),
                );
              }
            },
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                imageUrl,
                width: imageWidth,
                height: imageHeight,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
              color: isDark ? Colors.white : Colors.black,
              overflow: TextOverflow.ellipsis,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
          ),
          const SizedBox(height: 4),
          Text(
            progress,
            style: TextStyle(
              color:
                  isDark
                      ? Colors.grey[300]
                      : const Color.fromRGBO(120, 100, 90, 1),
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}





