// ignore: unused_import
import 'dart:io';
// import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:gym_app/Pages/constants.dart';
import 'package:gym_app/Pages/home.dart';
import 'package:gym_app/auth/forgot_password.dart';
import 'package:gym_app/auth/register.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'dart:async';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
   final formkey = GlobalKey<FormState>();

  void goToRegister() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const Register()),
    );
  }
  void goToForgotPassword(){
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) =>const ForgotPassword()),
      );
  }
  bool _ispasswordHidden  = true;
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController= TextEditingController();

 String? validateEmail(String? value){
 if(value == null || value.trim().isEmpty){
  return "Email field is required";
 }
 final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
   if(!emailRegex.hasMatch(value)){
    return "Enter a valid email";
   }
   return null;
  }

 String? validatePassword(String? value){
  if(value == null || value.trim().isEmpty){
    return "password field required";
  }
  return null;
 }
 final storage = FlutterSecureStorage();
 bool isLoading = true;

 Future <void> login()async{
 if(formkey.currentState!.validate()){ 
  setState(() {
    isLoading = true;
  });
 try{
 // close in the validation
 final url = Uri.parse('$baseUrl/login');
 
 final response = await http.post(
  url,
  headers: {
    'Accept' : 'application/json',
    'Content-type' : 'application/json',
  },
  body: jsonEncode({
    'email': emailController.text,
    'password': passwordController.text,
  })
 );
 final data = jsonDecode(response.body);
 if(response.statusCode == 201){
  final token = data['token'];
  final user = data['user'];
  
  await storage.write(key: 'token', value: token);
  await storage.write(key: 'user', value: jsonEncode(user));
 
  ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(content: Text(data['message'] ?? 'Login successful'),backgroundColor: Colors.green, duration: Duration(seconds: 5)));

  await Future.delayed(const Duration(seconds: 2));

 Navigator.of(context).pushReplacement( 
  MaterialPageRoute(builder: (context)=> Home()));
 }else{
  ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(content: Text(data['message'] ?? 'Login unsuccessful'),backgroundColor: Colors.red,));
 }
 } catch (e) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("$e")));
        setState(() {
          isLoading = false;
        });
 }
 }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,

      appBar: AppBar(
        title: Text('App bar'),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),

      body: Padding(
        padding: const EdgeInsets.all(45.0),
        child: Form(
          key: formkey,
          child: Column(
              children: [
                Center(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 30),
                    child: Text(
                      'Login',
                      style: TextStyle(
                        color: Colors.black26,
                        fontWeight: FontWeight.bold,
                        fontSize: 21.0,
                      ),
                    ),
                  ),
                ),
            
               
                  
                   TextFormField(
                    validator: validateEmail,
                    controller: emailController,
                    decoration: InputDecoration(
                      label: Text('Email'),
                      prefixIcon: Icon(Icons.email),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),
                
            
                SizedBox(height: 10),
            
                TextFormField(
                  controller: passwordController,
                  obscureText: _ispasswordHidden,
                  decoration: InputDecoration(
                    label: Text('password'),
                    prefixIcon: Icon(Icons.lock),
                    suffixIcon: IconButton(onPressed: (){
                      setState(() {
                        _ispasswordHidden = !_ispasswordHidden;
                      });
                    }, icon: Icon(_ispasswordHidden ? Icons.visibility_off: Icons.visibility)),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
            
                SizedBox(height: 10),
            
                ElevatedButton(
                  onPressed: login,
                  child: Text('login'),
                ),
            
                SizedBox(height: 10),
                
                const Text("Don't have an account ?"),
                GestureDetector(
                  onTap: goToRegister,   
                  child: const Text(
                    "Register",         
                    style: TextStyle(
                      color: Colors.blueGrey,
                      fontWeight: FontWeight.bold,
                    
                    ),
                    
                  ),
                ),
                
                GestureDetector(
                  onTap: goToForgotPassword,   
                  child: const Text(
                    "Forgot password",         
                    style: TextStyle(
                      color: Colors.blueGrey,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                
              ],
            ),
        ),
        
      ),
    );
  }
}