import 'package:flutter/material.dart';
import 'page4.dart';


void main() {
  runApp(Page6());
}

class Page6 extends StatelessWidget {
  const Page6({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BookDetailPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class BookDetailPage extends StatelessWidget {
  const BookDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE4DBD8),
      body: Center(
        child: SingleChildScrollView( // عشان المحتوى يبين لو كبير
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 10,
                  offset: Offset(0, 10),
                ),
              ],
            ),
            width: 350,
            // height: 550, ← شيلناها عشان ياخد حجم المحتوى
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                 Container(
                  decoration:BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                      color :const Color.fromARGB(255, 132, 130, 127),
                      spreadRadius: 3,
                      blurRadius: 5,
                      offset: const Offset(0, 2),
                      ),
                    ],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: 
                   Image.asset('images/قربان-آل-يونس.webp', height: 180,),
                ),
                const SizedBox(height: 20),
                const Text(
                  'قربان آل يونس',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const Text(
                  'By: أحمد خيري العمري',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.star, color: Colors.orange, size: 20),
                    Icon(Icons.star, color: Colors.orange, size: 20),
                    Icon(Icons.star, color: Colors.orange, size: 20),
                    Icon(Icons.star, color: Colors.orange, size: 20),
                    Icon(Icons.star_border, color: Colors.orange, size: 20),
                  ],
                ),
                const SizedBox(height: 20),
                const Text(
                  'نبذة عن الكتاب',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                const Text(
                  "الكتاب يتناول قصة صهيب، مهندس أمريكي من أصل عراقي، يزور الموصل لأول مرة لتقديم تصميم لإعادة بناء مرقد النبي يونس. تتحول زيارته المهنية إلى رحلة لاكتشاف أسرار عائلية قديمة أثرت في شخصيته دون أن يدرك، ويكتشف مع أقاربه الذين يلتقيهم لأول مرة أن ما يربطهم أعمق من مجرد صلة الدم، إذ يجمعهم سرٌّ غامض يواجهونه معًا.",
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8,
                  children: const [
                    Chip(label: Text('Novel')),
                    Chip(label: Text('History')),
                  ],
                ),
                const SizedBox(height: 20),
                const Text(
                  '400 EGP',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFe4dbd8),
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text('Add to Bookshelf'),
                ),
                 
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Page4()),
                    );
                  },
                  child: Text('Back to The page'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}