import 'package:flutter/material.dart';

class Nutrition extends StatefulWidget {
  const Nutrition({super.key});

  @override
  State<Nutrition> createState() => _NutritionState();
}

class _NutritionState extends State<Nutrition> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 70, 77, 70),
      body:Padding(
      padding: EdgeInsetsGeometry.all(8),
      child: ListView(
        children: [
          Text('Healthy Nutrition', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),),
          Image.asset('assets/images/nutrition2.jpg'),
          Text('Nutrition consultation', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),),
          SizedBox(height: 10,),
          Image.asset('assets/images/nutrition1.jpg'),
        ],

      ),
      ) ,
  

      
           
    );
  }
}