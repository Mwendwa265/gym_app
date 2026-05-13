import 'dart:async';

import 'package:flutter/material.dart';
import 'package:gym_app/auth/login.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState(){
    super.initState(); //inherits initstate from the super class
    Timer(Duration(seconds:5),(){
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => Login()));
    });
  }
  // ignore: annotate_overrides
  Widget build(BuildContext context) {
    return Scaffold(
      body:Container(
         width: double.infinity,
         height: double.infinity,
         decoration: BoxDecoration(
         gradient: LinearGradient(
            colors: [
               Color.fromARGB(255, 37, 44, 48), const Color.fromARGB(255, 54, 57, 59),
                         
              ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
             ),
        ),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/gymlogo.png' , alignment: Alignment.center,),
            CircularProgressIndicator(color: Colors.white, padding: EdgeInsets.only(bottom: 20),),
          ],
        ),
      ),
    );
  }
}