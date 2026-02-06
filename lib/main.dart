import 'package:commerce_app/animation.dart';
import 'package:commerce_app/loginPage.dart';
import 'package:commerce_app/nextPage.dart';
import 'package:flutter/material.dart';


void main() => runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    )
);

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: double.infinity,
        decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage("assets/images/twoo.png") , fit: BoxFit.cover)
        ),

        child: Container(
          decoration: BoxDecoration(
              gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  colors: [Colors.black.withOpacity(.9) , Colors.black.withOpacity(.4)])
          ),

          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                FadeAnimation(1,Text("Brand New Perspective" , style: TextStyle(color: Colors.white , fontSize: 40, fontWeight: FontWeight.bold),)),
                SizedBox(height: 20,),
                FadeAnimation(1,Text("Let's start with our New Collection" , style: TextStyle(color: Colors.white),)),
                SizedBox(height: 100,) ,
                FadeAnimation(
                  1.2, MaterialButton(onPressed: (){
                  Navigator.of(context).push(MaterialPageRoute(builder: (context)=>Nextpage()));
                } ,
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: Colors.white,
                    ),child: Center(child: Text("Get Start" , style: TextStyle(color: Colors.black , fontWeight: FontWeight.bold),),),
                  ),),
                ),

                SizedBox(height: 20,),

                FadeAnimation(
                  1.2, MaterialButton(onPressed: (){
                  Navigator.of(context).push(MaterialPageRoute(builder: (context)=>LoginPage()));
                } ,
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white),
                      borderRadius: BorderRadius.circular(50),
                    ),child: Center(child: Text("Create Account" , style: TextStyle(color: Colors.white , fontWeight: FontWeight.bold),),),
                  ),),
                ),
                SizedBox(height: 20,)
              ],
            ),
          ),
        ),
      ),
    );
  }
}
