import 'package:flutter/material.dart';
import 'package:segundo_parcial/presentation/widget/layout/drawer_widget.dart';

class HomeScreen extends StatelessWidget {
  static const String name = 'home_screen';
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Screen'),
        backgroundColor: Colors.deepPurple,
      ),
      drawer: DrawerWidget(),
    );
  }
}