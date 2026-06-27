import 'package:flutter/material.dart';
void main() {
  runApp(YoutubeApp());
}
class YoutubeApp extends StatelessWidget {
  const YoutubeApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: YoutubeHome(),
    );
  }
}
class YoutubeHome extends StatelessWidget {
  const YoutubeHome({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
              'assets/images.JPG',
              height: 50,
            ),

            SizedBox(width: 5),

            Text(
              "YOUTUBE",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),

          ],
        ),


        actions: [

          IconButton(
            onPressed: () {
              print("Search clicked");
            },
            icon: Icon(Icons.search),
          ),

          SizedBox(width: 15),

          IconButton(
            onPressed: () {
              print("Notification clicked");
            },
            icon: Icon(Icons.notifications),
          ),

        ],

        backgroundColor: Colors.black,
        foregroundColor: Colors.white,

      ),



      body: Column(

        children: [


          Container(

            margin: EdgeInsets.all(10),

            width: 300,

            height: 200,


            child: ClipRRect(

              borderRadius: BorderRadius.circular(10),


              child: Image.asset(
                'assets/thumbnail.PNG',
                fit: BoxFit.cover,
              ),

            ),

          ),



          SizedBox(height: 10),



          Row(

            crossAxisAlignment: CrossAxisAlignment.start,

            children: [


              CircleAvatar(

                radius: 22,

                backgroundImage: AssetImage(
                  'assets/Slogo.JPG',
                ),

              ),



              SizedBox(width: 10),



              Expanded(

                child: Column(

                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [


                    Text(

                      "My First Youtube Video",

                      style: TextStyle(

                        fontSize: 18,

                        fontWeight: FontWeight.bold,

                      ),

                    ),



                    SizedBox(height: 5),



                    Text(

                      "Zohaib Channel • 10K views • 2 days ago",

                      style: TextStyle(

                        color: Colors.grey,

                      ),

                    ),


                  ],

                ),

              ),



              IconButton(

                onPressed: () {

                  print("More button clicked");

                },

                icon: Icon(Icons.more_vert),

              ),


            ],

          ),


        ],

      ),



      bottomNavigationBar: BottomNavigationBar(

        onTap: (index){

          print("Bottom button $index clicked");

        },


        type: BottomNavigationBarType.fixed,

        selectedItemColor: Colors.black,

        unselectedItemColor: Colors.grey,

        showUnselectedLabels: true,


        items: [


          BottomNavigationBarItem(

            icon: Icon(Icons.home),

            label: "Home",

          ),



          BottomNavigationBarItem(

            icon: Icon(Icons.short_text),

            label: "Shorts",

          ),



          BottomNavigationBarItem(

            icon: Icon(Icons.subscriptions),

            label: "Subscriptions",

          ),



          BottomNavigationBarItem(

            icon: Icon(Icons.video_library),

            label: "Library",

          ),


        ],

      ),

    );
  }
}