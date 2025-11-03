import 'package:flutter/material.dart';//بصو هنا بنستدعي الحاجه الي هنستخدمها واي page هننتقل ليها
import 'Sign.dart';

void main() {
  runApp(BooklyApp());
}

class BooklyApp extends StatelessWidget {
  const BooklyApp({super.key});
 //ده ال class الاساسي بتاع ال page
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: MainPage(), debugShowCheckedModeBanner: false);
  }
}

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // خلفية بيج فاتح
          Container(color: Color.fromARGB(255, 231, 220, 209)),
          //الصوره الي فوق
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: ClipPath(
              clipper: WaveClipper(),
              child: Container(
                height: 400,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(
                      'images/iconbook3.jpg',
                    ), 
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
         
          Positioned(
            top: 400,
            left: 0,
            right: 0,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
               
                Text(
                  'Bookly',//تنسيق اللوجو 
                  style: TextStyle(
                    fontSize: 50,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 20),
             
                Text( //تنسيق الكلام
                  'Start Your Journey With Books',
                  style: TextStyle(fontSize: 20, color: Colors.black54),
                ),
                SizedBox(height: 50),
               
                IconButton(
                  icon: Icon( //الأيقونة و اللون والحجم بتاعها
                    Icons.arrow_forward,
                    color: Colors.black,
                    size: 40,
                  ),
                  onPressed: () { //دي بنستخدمها بنحطها في الحاجه الي عايزين ندوس عليها تنقلنا ل صفحه تانيه
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Sign()),//امر الانتقال ل صفحه انشاء اكونت (هتكلم عربي علي كلو علشان لما بكتب انجليزي ف نص الكلام الكلام بيتعكس وبتاع )
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class WaveClipper extends CustomClipper<Path> {//انا عارفه انها مش باينه علشان الاوان قريبه من بعض بس ده كلاس علشان يخلي الفرق بين الخلفيه والصوره علي شكل نص دواريه كده (كنت عايزه اعملو زي موجه بس معرفتش )
  @override
  Path getClip(Size size) {
    var path = Path();
    path.lineTo(0, 0);
    path.lineTo(0, size.height - 30);
    path.quadraticBezierTo(
      size.width / 2,
      size.height,
      size.width,
      size.height - 30,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return false;
  }
}
