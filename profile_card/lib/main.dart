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
      title: 'Profile Card App',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey.shade50,
      appBar: AppBar(
        title: const Text('My Profile'),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 12,
                  offset: Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Profile Image
                ClipOval(
                  child: Image.network(
                    'https://i.pravatar.cc/300',
                    width: 110,
                    height: 110,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: 110,
                        height: 110,
                        color: Colors.indigo.shade100,
                        child: const Icon(
                          Icons.person,
                          size: 65,
                          color: Colors.indigo,
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 18),

                // Name
                const Text(
                  'Amareswarapu RamPrasannaKumar',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    color: Colors.indigo,
                  ),
                ),

                const SizedBox(height: 8),

                // Course
                const Text(
                  'B.Tech CSE (AI & ML)',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),

                const SizedBox(height: 20),

                const Divider(),

                // Skills Heading
                const Text(
                  'My Skills',
                  style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 12),

                // Skills using Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    skillBox('Python'),
                    skillBox('Flutter'),
                    skillBox('Dart'),
                  ],
                ),

                const SizedBox(height: 25),

                // Contact Information
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Contact Information',
                    style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
                  ),
                ),

                const SizedBox(height: 12),

                const Row(
                  children: [
                    Icon(Icons.email, color: Colors.indigo),
                    SizedBox(width: 10),
                    Expanded(child: Text('aramprasannakumar@gmail.com')),
                  ],
                ),

                const SizedBox(height: 12),

                const Row(
                  children: [
                    Icon(Icons.school, color: Colors.indigo),
                    SizedBox(width: 10),
                    Expanded(child: Text('Mahendra Institute of Technology')),
                  ],
                ),

                const SizedBox(height: 20),

                // Footer
                const Text(
                  'Thank you for visiting my profile!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.indigo,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget skillBox(String skill) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: Colors.indigo.shade50,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        skill,
        style: const TextStyle(
          color: Colors.indigo,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
