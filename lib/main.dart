import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PinkDashboard(),
    );
  }
}

class PinkDashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFF0F5), // pink soft
      appBar: AppBar(
        backgroundColor: Color(0xFFFF69B4),
        elevation: 0,
        centerTitle: true,
        title: Text(
          "Pink Dashboard",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [

            // PROFILE CARD
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Color(0xFFFFB6C1),
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.pink.shade100,
                    blurRadius: 10,
                    offset: Offset(0, 5),
                  )
                ],
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 45,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.person,
                      size: 50,
                      color: Colors.pink,
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    "Nur Afni",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    "Flutter Designer",
                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 25),

            // MENU ICONS
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                menuBox(Icons.favorite, "Favorite"),
                menuBox(Icons.camera_alt, "Gallery"),
                menuBox(Icons.settings, "Settings"),
              ],
            ),

            SizedBox(height: 25),

            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "My Activities",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.pink,
                ),
              ),
            ),

            SizedBox(height: 10),

            // LIST MENU
            Expanded(
              child: ListView(
                children: [
                  activityCard(Icons.shopping_bag, "Shopping List"),
                  activityCard(Icons.music_note, "Favorite Music"),
                  activityCard(Icons.book, "Reading Notes"),
                  activityCard(Icons.star, "Wishlist"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget menuBox(IconData icon, String text) {
    return Container(
      width: 100,
      height: 100,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.pink.shade100,
            blurRadius: 8,
            offset: Offset(0, 4),
          )
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.pink, size: 30),
          SizedBox(height: 8),
          Text(
            text,
            style: TextStyle(
              color: Colors.pink,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget activityCard(IconData icon, String title) {
    return Card(
      color: Colors.white,
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Color(0xFFFFB6C1),
          child: Icon(icon, color: Colors.white),
        ),
        title: Text(title),
        trailing: Icon(Icons.arrow_forward_ios, color: Colors.pink),
      ),
    );
  }
}