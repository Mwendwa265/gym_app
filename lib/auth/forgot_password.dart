import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:gym_app/Pages/home.dart';
import 'package:gym_app/auth/login.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  @override
  Widget build(BuildContext context) {
 return Scaffold(
      
      appBar: AppBar(
        title: Text('App bar'),
        centerTitle: true,
        backgroundColor:Colors.blueGrey ,
     ),
     
      body: Column(
        children: [

            Center(
              child: Text('Forgot Password', style: TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
              ),),
            ),  
        
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: TextField(
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.email),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(40.0)),
                label: Text('Email')
                )
              ),
          ),

          SizedBox(height: 10,),

          ElevatedButton(
            onPressed: (){
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Home(),)
              );
              
           
          },
          child:Text('Login')),
          SizedBox(height: 10,),

          RichText(text: TextSpan(
            children:[
            TextSpan(
              recognizer: TapGestureRecognizer()..onTap =(){
                 Navigator.push(
                 context,
                MaterialPageRoute(builder: (context) => const Login()),
               );
              },
            ),
          ] )
          ),
        ]),
    );
  }
}