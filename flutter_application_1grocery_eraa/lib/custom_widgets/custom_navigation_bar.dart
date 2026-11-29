import 'package:flutter/material.dart';
import 'package:flutter_application_1grocery_eraa/screens/account_screen.dart';
import 'package:flutter_application_1grocery_eraa/screens/explore_screen.dart';
import 'package:flutter_application_1grocery_eraa/screens/home_screen.dart';
import 'package:flutter_application_1grocery_eraa/screens/login_screen.dart';
import 'package:flutter_application_1grocery_eraa/screens/sign_up_screen.dart';

class CustomNavigationBar extends StatefulWidget {
  const CustomNavigationBar({super.key});

  @override
  State<CustomNavigationBar> createState() => _CustomNavigationBarState();
}

class _CustomNavigationBarState extends State<CustomNavigationBar> {
  int currentIndex = 0;

  final List<Widget> screens = [
    HomeScreen(),
    LoginScreen(),
    SignUpScreen(),
    AccountScreen(),
    ExploreScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Color(0xFF53B175),
        unselectedItemColor: Color(0xFF181725),
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.login), label: 'Login'),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_add),
            label: 'Sign Up',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Account'),

          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Explore'),
        ],
      ),
    );
  }
}
