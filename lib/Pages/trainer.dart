import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:gym_app/Pages/constants.dart';
import 'package:gym_app/Pages/home.dart';
import 'package:http/http.dart' as http;
class Trainer extends StatefulWidget {
  const Trainer({super.key});

  @override
  State<Trainer> createState() => _TrainerState();
}

class _TrainerState extends State<Trainer> {
  final formkey = GlobalKey<FormState>();
  final TextEditingController exerciseController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

 String? validateexercise(String? value){
  if(value == null || value.trim().isEmpty){
    return 'Exercise field required';
  }
   return null;
  }

  String? validatedescription(String? value){
    if(value ==null || value.trim().isEmpty){
      return  'Enter the description field';
    }
    return null;
  }
 final storage = FlutterSecureStorage();
bool isLoading = true;
 Future<String?> getToken()async{
  String? token = await storage.read(key: 'token');
   return token;
 }
 Future <void> addtraining() async{
 if(formkey.currentState!.validate()){
  setState(() {
    isLoading = true;
  });
  
try{
  final token = await getToken();
  final url = Uri.parse('$baseUrl/savecategory');
  final responce = await http.post(
    url,
    headers: {
      'Accept': 'application/json',
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token'
    },
    body: jsonEncode({
      'name': exerciseController.text,
      'description': descriptionController.text,
    })
  );
  final data = jsonDecode(responce.body);
  if(responce.statusCode == 201){
   final exercise = data['name'];
   final result = data['description'];

   await storage.write(key: 'name', value: exercise);
   await storage.write(key: 'description', value: result);

   ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(content: Text(data['message'] ?? 'Exercise created successful'),backgroundColor: Colors.green, duration: Duration(seconds: 5)));

  await Future.delayed(const Duration(seconds: 2));

  Navigator.of(context).pushReplacement( 
  MaterialPageRoute(builder: (context)=> Home()));
  }
}catch(e){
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
      // appBar: AppBar(
      //   title: Text('add training'),
      //   centerTitle: true,       
      // ),


      body: Form(
        key: formkey,
        child: Column(
          children: [
            Center(
              child: Padding(padding: EdgeInsetsGeometry.all(20),
              child: Text('Add Training', style: TextStyle(fontSize: 20 , fontWeight: FontWeight(20)),),
              ),
            ),
            TextFormField(
              validator: validateexercise,
              controller: exerciseController,
              decoration: InputDecoration(
                label: Text('Exercise'),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
        
            SizedBox(height: 10,),
        
            TextFormField(
              validator: validatedescription,
              controller: descriptionController,
              decoration: InputDecoration(
                label: Text('Description'),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            SizedBox(height: 10,),
            ElevatedButton(
              onPressed: addtraining,
             child: Text('add')),
             
          ],
        ),
      ),
    ); 
  }
}