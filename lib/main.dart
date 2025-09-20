import 'package:flutter/material.dart';
import 'package:project_1_profile_card_app/TStyle.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profile',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const MyHomePage(title: 'Profile'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body:Center(
        child: Container(
          width: 400,
          height: 700,
          decoration: BoxDecoration(color: Color.fromRGBO(38,35,92,100),borderRadius: BorderRadius.circular(30) ),
          child: Column(

            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                  radius: 80,
                  backgroundImage: (AssetImage('assets/images/img.jpeg')),
              ),
              Text("Musa Jutt",style: heading().copyWith(color: Colors.white),),
              Text("Software Engineer",style: TextStyle(color: Colors.white70,fontSize: 25),),
              Padding(
                padding: const EdgeInsets.all(9.0),
                child: Center(child: Text("I’m an Android & Flutter developer passionate about building clean, user-friendly mobile apps. I love solving real-world problems with code and continuously improving my skills to create impactful digital solutions.",style: TextStyle(fontSize: 15,color:Colors.white ),)),
              ),
              Container(
                margin: EdgeInsets.symmetric(vertical: 10,horizontal: 10),
                child:ElevatedButton(onPressed: (){}, child: Text("mmusajutt@gmail.com",style: TextStyle(fontSize: 20,),),style: ElevatedButton.styleFrom(
                  backgroundColor: Color.fromRGBO(105, 96, 184, 100),
                  foregroundColor: Colors.white,
                ),),
              ),
            Container(height: 80,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                InkWell(
                  onTap: (){
                    print("https://www.youtube.com/watch?v=1bQwDO88Gyw&t=28225s");
                  },
                  child: Container(
                    height: 40,
                    width: 40,
                    child: Image.asset('assets/images/xLogo.png')),
                ),
                Container(
                    height: 40,
                    width: 50,
                    child: Image.asset('assets/images/Insta.png')),
                Container(
                    height: 40,
                    width: 40,
                    child: Image.asset('assets/images/ln.png')),
                Container(
                    height: 40,
                    width: 40,
                    child: Image.asset('assets/images/gitHubLogo.png')),
                Container(
                    height: 40,
                    width: 40,
                    child: Image.asset('assets/images/FB.png')),


              ],
            )





            ],
          ),

        ),
      ));
  }
}
