import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:gym_app/Pages/constants.dart';
import 'package:gym_app/Pages/home.dart';
import 'package:gym_app/auth/forgot_password.dart';
import 'package:gym_app/auth/register.dart';
import 'package:http/http.dart';
import 'package:http/http.dart' as http;

class Login2 extends StatefulWidget {
  const Login2({super.key});

  @override
  State<Login2> createState() => _Login2State();
}

class _Login2State extends State<Login2> {
  void goToRegister(){
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context)=> Register()),
      );
  }
  void goToForgotPassword(){
    Navigator.push(
      context,
     MaterialPageRoute(builder: (context)=> ForgotPassword()),
     );
  }

final formkey = GlobalKey<FormState>();
final storage = FlutterSecureStorage();

  bool _ispasswordHidden = true;
final TextEditingController emailController = TextEditingController();
final TextEditingController passwordController = TextEditingController();

String? validateEmail(String? value){
  if(value == null || value.trim().isEmpty){
    return 'Enter the Email field';
  }
final emailRegex = RegExp(r"^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,253}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,253}[a-zA-Z0-9])?)*$");
if(!emailRegex.hasMatch(value)){
  return 'Invalid email address';
}
 return null;
}

String? validatePassword(String? value){
  if(value == null || value.trim().isEmpty){
    return 'Enter the Password field';
  }
 return null; 
}
Future <void> Login2 ()async{
  if(formkey.currentState!.validate()){
try{
final url = Uri.parse('$baseUrl/login');
final response = await http.post(
  url,
  headers: {
    'Accept': 'application/json',
    'Content-type': 'application/json',
  },
  body: jsonEncode({
    'email':emailController.text,
    'password':passwordController.text,
  })
);
final data = jsonDecode(response.body);
if(response.statusCode == 201){
final user = data['user'];
final token = data['token'];

await storage.write(key: 'user', value:jsonEncode(user));
await storage.write(key: 'token', value: token);
print(token);

ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(content: Text(data['message'] ?? 'Login successfull'),backgroundColor:Colors.green ,duration: Duration(seconds: 5),));

  await Future.delayed(const Duration(seconds: 2));

Navigator.of(context).pushReplacement(
  MaterialPageRoute(builder: (context)=> Home()));
}else{
  ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(content: Text(data['message'] ?? 'Failed to login'),backgroundColor:Colors.red ,duration: Duration(seconds: 5),));
}
}catch(e){
  ScaffoldMessenger.of(context,).showSnackBar(SnackBar(content: Text("$e")));
}
}
}
  @override
  
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Login'),
        centerTitle: true,
        backgroundColor: Colors.cyan,
      ),

      body: Padding(padding: EdgeInsetsGeometry.all(45),
      child: Form(
        key: formkey,
        child: Column(
          children: [
            Center(
              child: Padding(padding:const EdgeInsetsGeometry.only(top: 30),
              child: Text('Login',
              style:TextStyle(
                fontSize:20 , 
                fontWeight:FontWeight(20) ,) ,
              ),
              ),
            ),
        
            SizedBox(height: 10,),
        
            TextFormField(
              validator: validateEmail,
              controller: emailController,
              decoration: InputDecoration(
                label: Text('Email'),
                prefixIcon: Icon(Icons.email),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(13)
                )
              ),            
            ),
            SizedBox(height: 10,),
        
            TextFormField(
              validator: validatePassword,
              controller: passwordController,
              obscureText: _ispasswordHidden,
              decoration: InputDecoration(
                label: Text('Password'),
                prefixIcon: Icon(Icons.lock),
                suffixIcon:IconButton(onPressed: (){
                  setState(() {
                    _ispasswordHidden = !_ispasswordHidden;
                  });
                }, icon: Icon(_ispasswordHidden ? Icons.visibility_off : Icons.visibility)) ,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(13),
                ),

              ),
            ),
            SizedBox(height: 10,),
            
            ElevatedButton(
              onPressed:Login2,
               child: Text('Login'),
               ),

               SizedBox(height: 10,),

               GestureDetector(
              onTap: goToForgotPassword,
              child: Text('Forgot Password ?',
               style: TextStyle(fontSize: 15 , fontWeight:FontWeight(12), color: Colors.lightBlue),),
           ),

            const Text('Dont have an account?'),
            GestureDetector(
              onTap: goToRegister,
              child: Text('Register',
               style: TextStyle(fontSize: 20 , fontWeight:FontWeight(12), color: Colors.lightBlue),),
            ),
  
          ], 
        ),
      ),
      ),  
    );
  }
}