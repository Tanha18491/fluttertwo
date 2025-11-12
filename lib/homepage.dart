import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 81, 136, 163),
        foregroundColor: Colors.tealAccent,
        title: const Text("Flutter App"),
        actions: const [
          IconButton(onPressed: null, icon: Icon(Icons.search)),
          IconButton(onPressed: null, icon: Icon(Icons.settings)),
        ],
      ),

      // Proper Drawer
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: Colors.blueGrey),
              accountName: Text("Name"),
              accountEmail: Text("Email"),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.person, size: 40),
              ),
            ),
            const ListTile(leading: Icon(Icons.home), title: Text("Home Page")),
            const Divider(),
            const ListTile(
              leading: Icon(Icons.contacts),
              title: Text("Contact Page"),
            ),
            const ListTile(leading: Icon(Icons.person), title: Text("Profile")),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        tooltip: "Add",
        child: const Icon(Icons.add),
      ),

      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Buttons Row
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        elevation: 5,
                        fixedSize: const Size(120, 50),
                      ),
                      child: const Text("NewPage"),
                    ),
                    const SizedBox(width: 20),
                    TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom(
                        backgroundColor: Colors.blueGrey,
                        foregroundColor: Colors.white,
                        fixedSize: const Size(120, 50),
                      ),
                      child: const Text("Texted"),
                    ),
                    const SizedBox(width: 20),
                    OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        fixedSize: const Size(120, 50),
                      ),
                      child: const Text("Outlined"),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              Container(
                width: 400,
                height: 200,
                padding: const EdgeInsets.all(20),
                alignment: Alignment.centerRight,
                decoration: BoxDecoration(
                  color: Colors.blueGrey,
                  border: Border.all(color: Colors.white),
                  borderRadius: const BorderRadius.all(Radius.circular(30)),
                ),
                child: const Text(
                  "Hello World",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),

              const SizedBox(height: 20),

              // Card
              SizedBox(
                height: 200,
                width: 200,
                child: Card(
                  color: Colors.blueGrey,
                  elevation: 10,
                  child: const Padding(
                    padding: EdgeInsets.all(10.0),
                    child: Center(
                      child: Text(
                        "Hello",
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Image (make sure you declared it in pubspec.yaml)
              Image.asset('images/flutter.jpg', height: 100),
            ],
          ),
        ),
      ),
    );
  }
}
