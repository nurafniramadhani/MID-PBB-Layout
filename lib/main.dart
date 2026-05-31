import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TravelPage(),
    );
  }
}

class TravelPage extends StatelessWidget {
  TravelPage({super.key});

  final List<Map<String, dynamic>> menus = [
    {"icon": Icons.flight, "title": "Flights", "color": Colors.lightBlue},
    {"icon": Icons.location_on, "title": "Destinations", "color": Colors.amber},
    {"icon": Icons.hotel, "title": "Hotels", "color": Colors.green},
    {"icon": Icons.directions_car, "title": "Car Rentals", "color": Colors.pink},
    {"icon": Icons.train, "title": "Trains", "color": Colors.indigoAccent},
    {"icon": Icons.restaurant, "title": "Culinary", "color": Colors.deepOrange},
    {"icon": Icons.verified_user, "title": "Insurance", "color": Colors.teal},
    {"icon": Icons.confirmation_num, "title": "Coupons", "color": Colors.blueGrey},
    {"icon": Icons.celebration, "title": "Events", "color": Colors.lightGreen},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF6666CC),

      body: SafeArea(
        child: Center(
          child: Container(
            width: 390,
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 12,
                  offset: Offset(0, 4),
                ),
              ],
            ),

            child: SingleChildScrollView(
              child: Column(
                children: [

                  // STATUS BAR
                  Container(
                    color: Colors.yellow[600],
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 5,
                    ),
                    child: const Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "17:35",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        Row(
                          children: [
                            Icon(
                              Icons.signal_cellular_alt,
                              color: Colors.white,
                              size: 16,
                            ),
                            SizedBox(width: 4),
                            Icon(
                              Icons.wifi,
                              color: Colors.white,
                              size: 16,
                            ),
                            SizedBox(width: 4),
                            Icon(
                              Icons.battery_full,
                              color: Colors.white,
                              size: 16,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // HEADER KUNING
                  Container(
                    color: Colors.yellow[600],
                    padding: const EdgeInsets.all(15),
                    child: Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                      children: [

                        Row(
                          children: [
                            const Icon(
                              Icons.person,
                              size: 50,
                              color: Colors.indigo,
                            ),

                            const SizedBox(width: 10),

                            Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: const [
                                Text(
                                  "Nur Afni Ramadhani",
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  "nurafniramadhani2006@gmail.com",
                                ),
                              ],
                            ),
                          ],
                        ),

                        const Column(
                          children: [
                            Text("POINT"),
                            Text(
                              "825",
                              style: TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // BANNER
                  Stack(
                    children: [

                      Container(
                        height: 280,
                        width: double.infinity,
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Color(0xFF97A8FF),
                              Color(0xFF7B84FF),
                            ],
                          ),
                        ),
                      ),

                      Positioned(
                        top: 40,
                        left: 120,
                        child: Icon(
                          Icons.cloud,
                          size: 60,
                          color: Colors.indigo.shade300,
                        ),
                      ),

                      Positioned(
                        bottom: 60,
                        right: 60,
                        child: Icon(
                          Icons.cloud,
                          size: 40,
                          color: Colors.indigo.shade300,
                        ),
                      ),

                      Positioned(
                        left: 20,
                        bottom: 40,
                        child: Icon(
                          Icons.sailing,
                          size: 180,
                          color: Colors.indigo.shade900,
                        ),
                      ),

                      const Positioned(
                        right: 20,
                        top: 45,
                        child: Text(
                          "Get\n20%\nOFF",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 50,
                            fontWeight: FontWeight.bold,
                            color: Colors.yellow,
                          ),
                        ),
                      ),

                      Positioned(
                        bottom: 0,
                        child: Container(
                          height: 20,
                          width: 390,
                          color: const Color(0xFF1E245C),
                        ),
                      ),

                      const Positioned(
                        bottom: 6,
                        right: 30,
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 4,
                              backgroundColor: Colors.amber,
                            ),
                            SizedBox(width: 6),
                            CircleAvatar(
                              radius: 4,
                              backgroundColor: Colors.white,
                            ),
                            SizedBox(width: 6),
                            CircleAvatar(
                              radius: 4,
                              backgroundColor: Colors.white,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  // MENU GRID
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: GridView.builder(
                      shrinkWrap: true,
                      physics:
                          const NeverScrollableScrollPhysics(),
                      itemCount: menus.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: 15,
                        mainAxisSpacing: 15,
                        childAspectRatio: 0.8,
                      ),
                      itemBuilder: (context, index) {
                        return Column(
                          children: [

                            Container(
                              height: 85,
                              width: 85,
                              decoration: BoxDecoration(
                                color: menus[index]["color"],
                                borderRadius:
                                    BorderRadius.circular(12),
                              ),
                              child: Icon(
                                menus[index]["icon"],
                                color: Colors.white,
                                size: 40,
                              ),
                            ),

                            const SizedBox(height: 8),

                            Text(
                              menus[index]["title"],
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Colors.black54,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),

                  Container(
                    height: 8,
                    color: Colors.amber,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}