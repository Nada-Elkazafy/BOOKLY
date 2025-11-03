
import 'package:flutter/material.dart';
import 'page4.dart';


void main() {
  runApp(Page5());
}

class Page5 extends StatelessWidget {
  const Page5({super.key});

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
        child: SingleChildScrollView( 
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
                   Image.asset('images/التنين-الأخير.webp', height: 180,),
                ),
                
                
                const SizedBox(height: 20),
                const Text(
                  'التنين الأخير',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const Text(
                  'By: بولي هوين',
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
                  "تدور القصة حول يارا التي تلتقي بتنين يمنحها بيضة سحرية قد تنقذ أختها المريضة.\nتطاردها فرقة لاكتشاف التنانين، فتهرب لحماية البيضة وإنقاذ شقيقتها.",
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8,
                  children: const [
                    Chip(label: Text('Translators')),
                    Chip(label: Text('Fantasy and adventure')),
                    Chip(label: Text('Novel')),
                    Chip(label: Text('Young Aduld Literature')),
                  ],
                ),
                const SizedBox(height: 20),
                const Text(
                  '300 EGP',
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
                  child: Text(' Back To The page'),
                ),
              ],
              
            ),
          ),
        ),
      ),
    );
  }
}