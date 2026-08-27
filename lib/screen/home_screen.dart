import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  static const String routeName = 'homeScreen';
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: const Color.fromRGBO(255, 255, 255, 1),
          leading: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Image.asset('asset/Facebook (3).png'),
          ),
          actions: [
            Icon(Icons.add_circle_outline, color: Colors.black),
            const SizedBox(width: 10),
            Icon(Icons.search),
            const SizedBox(width: 10),
            Icon(Icons.messenger_outline_outlined, color: Colors.black),
            const SizedBox(width: 10),
          ],
          bottom: TabBar(
            tabs: [
              Tab(icon: Icon(Icons.home)),
              Tab(icon: Icon(Icons.video_library)),
              Tab(icon: Icon(Icons.storefront)),
              Tab(icon: Icon(Icons.account_circle)),
              Tab(icon: Icon(Icons.notifications)),
              Tab(icon: Icon(Icons.face_rounded)),
            ],
          ),
        ),
        body: Column(
          children: [
            Expanded(
              child: TextFormField(
                decoration: InputDecoration(
                  label: Text(
                    'whats in your mind ?',
                    style: TextStyle(color: Colors.grey),
                  ),
                  hintStyle: TextStyle(color: Colors.white),
                  prefixIcon: Icon(Icons.face_rounded),
                  suffixIcon: Icon(Icons.photo_library, color: Colors.green),
                ),
              ),
            ),

            Expanded(
              flex: 15,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 10,
                itemBuilder: (context, index) {
                  return Row(
                    spacing: 8,
                    children: [
                      Stack(
                        alignment: Alignment.bottomCenter,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            //column box
                            child: Image.asset(
                              'asset/sharm.webp',
                              width: 194,
                              height: 231,
                              fit: BoxFit.cover,
                            ),
                          ),
                          FilledButton(
                            style: FilledButton.styleFrom(
                              backgroundColor: Color(0xff024383),
                            ),
                            onPressed: () {},
                            child: Text(
                              ' Sharm El Shikh',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
