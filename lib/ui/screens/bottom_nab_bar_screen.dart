import 'package:flutter/material.dart';
import 'package:task_manager/ui/screens/cancelled_screen.dart';
import 'package:task_manager/ui/screens/completed_screen.dart';
import 'package:task_manager/ui/screens/home_screen.dart';
import 'package:task_manager/ui/screens/progress_screen.dart';

import '../widget/custom_toolbar.dart';

class BottomNabBarScreen extends StatefulWidget {
  const BottomNabBarScreen({super.key});

  @override
  State<BottomNabBarScreen> createState() => _BottomNabBarScreenState();
}

class _BottomNabBarScreenState extends State<BottomNabBarScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screen = [
    HomeScreen(),
    CompletedScreen(),
    CancelledScreen(),
    ProgressScreen()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomToolbar(
      ),
      body: _screen[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (int index) {
          _selectedIndex = index;
          setState(() {});
        },
        destinations: [
          NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.done), label: 'Completed'),
          NavigationDestination(icon: Icon(Icons.cancel), label: 'Cancelled'),
          NavigationDestination(icon: Icon(Icons.refresh), label: 'Progress'),
        ],
      ),
    );
  }
}