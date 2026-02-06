import 'package:flutter/material.dart';

void main() => runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Nextpage(),
    )
);

class Nextpage extends StatefulWidget {
  const Nextpage({super.key});

  @override
  State<Nextpage> createState() => _NextpageState();
}

class _NextpageState extends State<Nextpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        scrollDirection: Axis.vertical,
        children: [
          Container(
            height: 400,
            decoration: BoxDecoration(
                image: DecorationImage(
                    image: AssetImage("assets/images/s3.jpg"),fit: BoxFit.cover)
            ),
            child: Container(
              decoration: BoxDecoration(gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  colors: [Colors.black.withOpacity(.6) , Colors.black.withOpacity(.4)])),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        MaterialButton(
                            onPressed: (){
                              Navigator.pop(context);
                            },
                            child: Icon(Icons.arrow_back_ios_new , color: Colors.black54 , size: 20,)),

                        Row(
                          children: [
                            Icon(Icons.favorite , color: Colors.white ,size: 30,),
                            SizedBox(width: 11,),
                            Icon(Icons.shopping_cart , color: Colors.white ,size: 30,),
                          ],
                        )
                      ],
                    ),
                    SizedBox(height: 230,),
                    Text("Our New Collection" , style: TextStyle(color:Colors.white,fontWeight: FontWeight.bold , fontSize: 33),),
                    SizedBox(height: 20,),
                    Text("VIEW MORE >" , style: TextStyle(color: Colors.white, fontSize: 12),),
                    SizedBox(height: 20,)
                  ],
                ),
              ),
            ),
          ),
          //============================================================
          Padding(
            padding: EdgeInsets.only(left: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20,),
                Text("Categories" , style: TextStyle(color:Colors.black,fontWeight: FontWeight.bold , fontSize: 18),),
                Container(
                  height: 200,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      makeItem(image: 'assets/images/s4.jpg' , title: "Life Style"),
                      makeItem(image: 'assets/images/s8.jpg', title: "Modern"),
                      makeItem(image: 'assets/images/s7.jpg' , title: "Modern"),
                      makeItem(image: 'assets/images/s6.webp' , title: "Life Style"),
                      makeItem(image: 'assets/images/s3.jpg' , title: "Modern"),
                    ],
                  ),
                ),
                SizedBox(height: 12,),
                Text("Best Selling by Category" , style: TextStyle(color:Colors.black,fontWeight: FontWeight.bold , fontSize: 18),),
                Container(
                  height: 200,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      makeItem(image: 'assets/images/s2.jpg' , title: "salle"),
                      makeItem(image: 'assets/images/s10.png' , title: "Modern"),
                      makeItem(image: 'assets/images/s11.webp' , title: "Modern"),
                      makeItem(image: 'assets/images/s9.png' , title: "Life Style"),
                      makeItem(image: 'assets/images/style.jpg', title: "salle"),

                    ],
                  ),
                ),
                // SizedBox(height: 20,)
              ],
            ),

          ),

        ],
      ),
    );
  }

  Widget makeItem ({image , title}){
    return AspectRatio(aspectRatio:4/4,
        child:Container(
          margin: EdgeInsets.all(10),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              image: DecorationImage(
                  image: AssetImage(image), fit: BoxFit.cover)
          ),
          child: Container(
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    colors: [Colors.black.withOpacity(.6) , Colors.grey.withOpacity(.4)])
            ),
            child: Transform.translate(
                offset: Offset(10 , 140),
                child: Text(title , style: TextStyle(color: Colors.white , fontSize: 18 , fontWeight: FontWeight.bold),)),
          ),
        )
    );
  }

}



