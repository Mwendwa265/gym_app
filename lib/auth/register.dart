// ignore_for_file: unused_import

import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:gym_app/Pages/constants.dart';
import 'package:gym_app/auth/login.dart';
import 'dart:convert';

import 'package:http/http.dart' as http;

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {

  void goToLogin() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const Login()),
    );
   }
   bool _ispasswordHidden = true;
   bool _isconfirmationpasswordHidden = true;
   final formkey = GlobalKey<FormState>();
   final TextEditingController  nameController = TextEditingController();
   final TextEditingController  emailController = TextEditingController();
   final TextEditingController  phoneNumberController = TextEditingController();
   final TextEditingController  dateOfBirthController = TextEditingController();
   final TextEditingController  genderController = TextEditingController();
   final TextEditingController  passwordController= TextEditingController();
   final TextEditingController  confirmPasswordController = TextEditingController();
   final TextEditingController  gymLocationController = TextEditingController();

   String? validateName(String? value){
    if(value == null || value.trim().isEmpty){
      return 'Name field is required';
    }
    if(value.length <3){
      return "Name is too short";
    }
    return  null ;
   }

   String? validateEmail(String? value){
    if(value == null || value.trim().isEmpty){
      return 'Email field is required';
    }
    
   final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
   if(!emailRegex.hasMatch(value)){
    return "Enter a valid email";
   }
   return null;
   }

   String? validatephoneNumber(String? value){
    if(value == null || value.trim().isEmpty){
      return 'Phone number is required';
    }
    if(value.length !=10 && value.length !=13){
      return 'Enter a valid phone number , +254... or 07.. or 01...';
    }
    final RegExp kenyanPhoneRegExp = RegExp(r'^(?:254|\+254|0)?(7|1)\d{8}$');

    if (!kenyanPhoneRegExp.hasMatch(value)) {
      return 'Enter a valid Kenyan phone number';
    }
    return null;
   }

   String? validatePassword (String? value){
    if(value == null || value.trim().isEmpty){
    return 'Enter password field';
    }
    if(passwordController.text.trim() != confirmPasswordController.text.trim()){
      return 'Password do not match';
    }
    return null;
   }
 
   Future<void> register() async{
    if(formkey.currentState!.validate()){
      //validation passed
      final url = Uri.parse("$baseUrl/register");
      try{
      final responce = await http.post(
        url,
        headers:{
          'Accept' : 'application/json',
          'Content-type' : 'application/json',
        },
        body: jsonEncode({
          "name": nameController.text,
          "email": emailController.text,
          "password": passwordController.text,
          "confirm password": confirmPasswordController.text,
          "gender": genderController.text,
          "dateOfBirth": dateOfBirthController.text,
          "phoneNumber": phoneNumberController.text,
          "gymLocation": gymLocationController.text,
        })
      );
      
     final data = jsonDecode(responce.body) ;
     if(responce.statusCode == 201){
             ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(data['message'] ?? 'Registration successful')));

         Navigator.push(
          context,
          MaterialPageRoute (builder: (context) =>const Login()),
          );
     }else{
              ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(data['message'] ?? 'Registration failed')));
     }
    }
    catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.toString()}'))
        );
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
        child: SingleChildScrollView(   

          child: Form(
            key: formkey,
            child: Column(
              children: [
                
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 0),
                        child: Text(
                          'Register',
                          style: TextStyle(
                            color: Colors.black26,
                            fontWeight: FontWeight.bold,
                            fontSize: 21.0,
                          ),
                        ),
                      ),
                    ),
                  
                    TextFormField(
                      validator: validateName,
                      controller: nameController,
                      decoration: InputDecoration(
                        label: Text('name'),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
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
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                    ),
                  
                    SizedBox(height: 10),
                  
                    TextFormField(
                      validator: validatePassword,
                      controller: passwordController,
                      obscureText: _ispasswordHidden,
                      decoration: InputDecoration(
                        label: Text('password'),
                        prefixIcon: Icon(Icons.lock),
                        suffixIcon: IconButton(
                          onPressed: (){
                            setState(() {
                              _ispasswordHidden = !_ispasswordHidden ;
                            });
                          },icon: Icon(_ispasswordHidden ? Icons.visibility_off: Icons.visibility)),
                          //  icon:Icon(_ispasswordHidden ? Icon(Icons.visibility_off): Icons.visibility)), wrong
                          border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                    ),
                  
                    SizedBox(height: 10,),
                  
                    TextFormField(
                      validator: validatePassword,
                      controller: confirmPasswordController,
                      obscureText: _isconfirmationpasswordHidden,
                      decoration: InputDecoration(
                        label: Text('confirm password'),
                        prefixIcon: Icon(Icons.lock),
                        suffixIcon: IconButton(
                          onPressed: (){
                            setState(() {
                              _isconfirmationpasswordHidden = !_isconfirmationpasswordHidden ;
                            });
                          },icon: Icon(_isconfirmationpasswordHidden ? Icons.visibility_off: Icons.visibility)),
                          //  icon:Icon(_ispasswordHidden ? Icon(Icons.visibility_off): Icons.visibility)), wrong
                          border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                    ),
                  
                    SizedBox(height: 10),
                  
                    TextFormField(
                      validator: validatephoneNumber,
                      controller: phoneNumberController,
                      decoration: InputDecoration(
                        label: Text('phone number'),
                        prefixIcon: Icon(Icons.phone),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                    ),
                  
                    SizedBox(height: 10),
                  
                    TextFormField(
                      controller: genderController,
                      decoration: InputDecoration(
                        label: Text('gender'),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                    ),
                  
                    SizedBox(height: 10),
                  
                    TextFormField(
                      controller: dateOfBirthController,
                      decoration: InputDecoration(
                        label: Text('date of birth'),
                        prefixIcon: Icon( Icons.date_range_rounded),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                    ),
                  
                    SizedBox(height: 10),
                  
                    TextFormField(
                      controller: gymLocationController,
                      decoration: InputDecoration(
                        label: Text('gym location'),
                        prefixIcon:Icon(Icons.location_on),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                    ),
                      
                    const SizedBox(height: 10,),
                  
                    ElevatedButton(
                      onPressed: register,
                      child: Text('Register'),
                    ),
                  
                    const SizedBox(height: 10),
                  
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("Don't have an account ?"),
                        GestureDetector(
                          onTap: goToLogin,
                          child: const Text(
                            "Login",
                            style: TextStyle(
                              color: Colors.black87,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        )
                      ],
                    )
                  ],
                
              
            ),
          ),
        ),
      ),
    );
  }
}