import 'package:flutter/material.dart';
import 'package:first_app/components/block.dart';
import 'package:first_app/components/mood_selector.dart';

class HomePage extends StatelessWidget {
  final bool isDarkMode;
  final void Function() onToggleTheme;
  final Widget someBar;

  const HomePage({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
    required this.someBar,
  });

  // Declaring a function
  void doSomething() {
    // print bla
    print('Bla bla');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: isDarkMode
          ? null
          : const Color.fromARGB(255, 154, 247, 242),
      appBar: AppBar(
        backgroundColor: Colors.blue,
        elevation: 0,
        leading: IconButton(
          onPressed: doSomething,
          icon: const Icon(Icons.menu, color: Colors.black87),
        ),
        title: const Text(
          'Profile',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w500,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(
              isDarkMode ? Icons.light_mode : Icons.dark_mode,
              color: Colors.black87,
            ),
            onPressed: onToggleTheme,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              const SizedBox(height: 30),
              ClipOval(
                child: Image.asset(
                  'assets/son.jpg',
                  width: 130,
                  height: 130,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Chris is the Goat',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                  color: isDarkMode ? Colors.white : Colors.black87,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.school, size: 17, color: Colors.yellow),
                    SizedBox(width: 6),
                    Text(
                      'Student',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              const MoodSelector(),
              const SizedBox(height: 40),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Block(
                      'Miguel',
                      'assets/miguel.jpg',
                      colour: Color(0xFFEFE83B),
                      number: '1000%',
                    ),
                    SizedBox(width: 12),
                    Block(
                      'Burger King',
                      'assets/burger.jpg',
                      colour: Color(0xFF53D3F1),
                      number: '2121%',
                    ),
                    SizedBox(width: 12),
                    Block(
                      'Tuff',
                      'assets/tuff.jpg',
                      colour: Color(0xFFF05D75),
                      number: '6767%',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: someBar,
    );
  }
}
