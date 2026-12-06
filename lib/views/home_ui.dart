import 'package:material_ui/material_ui.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'about_ui.dart';
import 'bmi_ui.dart';
import 'bmr_ui.dart';

class HomeUi extends StatefulWidget {
  const HomeUi({super.key});

  @override
  State<HomeUi> createState() => _HomeUiState();
}

class _HomeUiState extends State<HomeUi> {
  // index of the tab currently shown (0 = About, 1 = BMI, 2 = BMR)
  int activeTab = 0;

  // pages shown in the body, same order as the bottom bar items
  final List<Widget> tabPages = const [
    AboutUi(),
    BmiUi(),
    BmrUi(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        title: const Text(
          'Body Health Calculator',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      // swap the page inside body instead of pushing a new route
      body: tabPages[activeTab],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: activeTab,
        selectedItemColor: Colors.deepOrange,
        unselectedItemColor: const Color.fromARGB(255, 188, 170, 146),
        onTap: (tappedIndex) {
          setState(() {
            activeTab = tappedIndex;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'About',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'BMI',
          ),
          BottomNavigationBarItem(
            icon: FaIcon(FontAwesomeIcons.heartCircleCheck),
            label: 'BMR',
          ),
        ],
      ),
    );
  }
}
