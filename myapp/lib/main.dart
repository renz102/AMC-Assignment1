import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomePage());
  }
}

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool showChat = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Hamburger Navigation
      drawer: Drawer(
        child: Column(
          children: [
            DrawerHeader(
              child: Center(
                child: Text('bURGER', style: TextStyle(fontSize: 22)),
              ),
            ),

            ListTile(leading: Icon(Icons.home), title: Text('Home')),

            ListTile(leading: Icon(Icons.person), title: Text('Profile')),

            ListTile(leading: Icon(Icons.settings), title: Text('Settings')),
          ],
        ),
      ),

      // App Bar
      appBar: AppBar(
        title: Text('MyApp'),
        backgroundColor: const Color.fromARGB(255, 255, 223, 150),
        foregroundColor: Colors.white,
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color.fromARGB(255, 255, 223, 150),
        child: Icon(Icons.chat, color: Colors.white),
        onPressed: () {
          setState(() {
            showChat = !showChat;
          });
        },
      ),
      // Main Screen
      body: Stack(
        children: [
          Center(child: Text('BALH BLAH BLAH', style: TextStyle(fontSize: 22))),

          // Chat Popup
          if (showChat)
            Positioned(
              top: 300,
              right: 80,
              child: Container(
                width: 250,
                height: 350,
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [BoxShadow(color: Colors.grey, blurRadius: 8)],
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Chats',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        IconButton(
                          icon: Icon(Icons.close),
                          onPressed: () {
                            setState(() {
                              showChat = false;
                            });
                          },
                        ),
                      ],
                    ),

                    Divider(),

                    ListTile(
                      leading: CircleAvatar(child: Icon(Icons.person)),
                      title: Text('Renz'),
                      subtitle: Text('Hoy Bading!'),
                    ),

                    ListTile(
                      leading: CircleAvatar(child: Icon(Icons.person)),
                      title: Text('Pio'),
                      subtitle: Text('Walang bakla dito boi?'),
                    ),

                    ListTile(
                      leading: CircleAvatar(child: Icon(Icons.person)),
                      title: Text('Valenzuela'),
                      subtitle: Text('Guten morgen puchos!'),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
