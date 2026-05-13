import 'package:flutter/material.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 75, 73, 73),
        title: Text('Dashboard'),
        centerTitle: true,
      ),
      body:ListView(
        children: [
          Container(
            child: Image.asset('assets/images/land1.jpg'),
          ),
          Container(
            child: Image.asset('assets/images/land2.jpg'), 
          ),
          Container(
            child: Image.asset('assets/images/News3.jpg'),
          ),
        ],
      )
    );
  }
}