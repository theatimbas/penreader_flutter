import 'package:flutter/material.dart';

void main() {
  runApp(const PenReaderApp());
}

class PenReaderApp extends StatelessWidget {
  const PenReaderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFFFF5F0), 
        primaryColor: const Color(0xFFF2C2C2), 
      ),
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;

  // 5 Pages requirement
  final List<Widget> _pages = [
    const HomePage(),
    const LibraryPage(),
    const NotesPage(),
    const ProfilePage(),
    const GalleryPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: Container(
        height: 85,
        decoration: const BoxDecoration(
          color: Color(0xFFF2C2C2), //
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(Icons.home_outlined, "Home", 0),
            _buildNavItem(Icons.menu_book_outlined, "Library", 1),
            _buildNavItem(Icons.assignment_outlined, "Notes", 2),
            _buildNavItem(Icons.account_circle_outlined, "Profile", 3),
            _buildNavItem(Icons.image_outlined, "Gallery", 4),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    bool isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedIndex = index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon, 
            size: 28, 
            color: isSelected ? Colors.brown : Colors.black87 
          ),
          Text(
            label, 
            style: TextStyle(
              fontSize: 12, 
              color: isSelected ? Colors.brown : Colors.black87,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            )
          ),
        ],
      ),
    );
  }
}

// --- 1. HOME PAGE ---
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView( 
      padding: const EdgeInsets.only(top: 60, left: 20, right: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Center(child: Text("Welcome to PenReader", style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500))),
          const SizedBox(height: 25),
          // Clickable Hero Card
          InkWell(
            onTap: () => print("Hero Card Clicked"), 
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: const Color(0xFFF2C2C2).withOpacity(0.6),
                borderRadius: BorderRadius.circular(25),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Hello Writer!", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text("Capture your thoughts and dive into a new story today", style: TextStyle(fontSize: 13)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 35),
          const Text("Featured Genres", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: ["Fiction", "Poetry", "Sci-Fi", "History", "Horror"].map((genre) {
                return Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: ElevatedButton( 
                    onPressed: () => print("Opening $genre category"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFF2C2C2).withOpacity(0.4),
                      foregroundColor: Colors.black,
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
                    ),
                    child: Text(genre),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

// --- 2. LIBRARY/PRODUCT PAGE ---
class LibraryPage extends StatelessWidget {
  const LibraryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(top: 60, left: 20, right: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Library & AI Tools", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          const ListTile(
            leading: Icon(Icons.auto_awesome, color: Colors.orangeAccent),
            title: Text("AI Voice Recognition", style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text("Status: Online"),
          ),
          const Divider(),
          const SizedBox(height: 15),
          // Clickable Editor Area
          GestureDetector(
            onTap: () => print("Keyboard opening..."),
            child: Container(
              height: 220,
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFF2C2C2)),
              ),
              child: const Text("Tap to start writing your masterpiece...", style: TextStyle(color: Colors.grey)),
            ),
          ),
          const SizedBox(height: 25),
          Row(
            children: [
              Expanded(child: _buildDevButton(Icons.play_circle_fill, "Listen (AI)")),
              const SizedBox(width: 15),
              Expanded(child: _buildDevButton(Icons.mic, "Dictate (AI)")),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDevButton(IconData icon, String label) {
    return ElevatedButton.icon( 
      onPressed: () => print("Triggering $label feature..."),
      icon: Icon(icon),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFF2C2C2),
        foregroundColor: Colors.black,
        padding: const EdgeInsets.symmetric(vertical: 15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      ),
    );
  }
}

// --- 3. NOTES PAGE ---
class NotesPage extends StatelessWidget {
  const NotesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(top: 60, left: 25, right: 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("My Notes", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 25),
            ...List.generate(4, (index) => Card( 
              margin: const EdgeInsets.only(bottom: 15),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: ListTile(
                onTap: () => print("Opening Note #$index"),
                title: Text("Draft Note #${index + 1}"),
                subtitle: const Text("Last edited recently"),
                trailing: const Icon(Icons.chevron_right),
              ),
            )),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => print("Creating new note..."),
        backgroundColor: const Color(0xFFF2C2C2),
        child: const Icon(Icons.add, color: Colors.black),
      ),
    );
  }
}

// --- 4. PROFILE PAGE ---
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(top: 60),
      child: Column(
        children: [
          const CircleAvatar(
            radius: 45,
            backgroundColor: Color(0xFFF2C2C2),
            child: Icon(Icons.person, size: 55, color: Colors.white),
          ),
          const SizedBox(height: 12),
          const Text("Althea Timbas", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const Text("Student Developer | PUP Biñan", style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 35),
          _buildClickableOption(Icons.wallet, "Earnings", "\$120.00"),
          _buildClickableOption(Icons.security, "Security Settings", ""),
          _buildClickableOption(Icons.cloud_sync, "Device Sync", ""),
          _buildClickableOption(Icons.logout, "Logout", ""),
        ],
      ),
    );
  }

  Widget _buildClickableOption(IconData icon, String title, String trailing) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      child: ListTile(
        onTap: () => print("Navigating to $title..."),
        tileColor: const Color(0xFFF2C2C2).withOpacity(0.3),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        leading: Icon(icon, color: Colors.black),
        title: Text(title),
        trailing: Text(trailing.isEmpty ? ">" : trailing, style: const TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }
}

// --- 5. GALLERY PAGE ---
class GalleryPage extends StatelessWidget {
  const GalleryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(top: 60, left: 20, right: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Media Gallery", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              children: List.generate(4, (index) => InkWell(
                onTap: () => print("Viewing image $index"),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: const Color(0xFFF2C2C2)),
                  ),
                  child: const Icon(Icons.image, size: 40, color: Colors.white),
                ),
              )),
            ),
          ],
        ),
      ),
    );
  }
}