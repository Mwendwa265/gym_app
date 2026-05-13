import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:gym_app/Pages/constants.dart';

import 'package:http/http.dart' as http;

class Communites extends StatefulWidget {
  const Communites({super.key});

  @override
  State<Communites> createState() => _CommunitesState();
}

class _CommunitesState extends State<Communites> {
List? data = [];
bool isLoading = true;
@override
void initState(){
  super.initState();
  loadData();
}

Future<void> loadData() async{
  try{
   var result = await getData();
   setState(() {
     data = result;
     isLoading = false;
   });
  }catch(e){}
}
  final storage = FlutterSecureStorage();

  Future<String?> getToken() async{
    String? token = await storage.read(key: "token");
     return token;
  }
  Future<List> getData() async {
    final token = await getToken();
    final url =Uri.parse('$baseUrl/getcategories');

    final responce = await http.get(
      url,
      headers:{
          'Content-type': 'application/json',
          'Authorization':'Bearer $token',
      },
    );
    if(responce.statusCode == 200){
      return jsonDecode(responce.body);
    }else{
      throw Exception('Failed to load data');
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Training list'),
        centerTitle: true,
        
      ),
     body:isLoading?Center(child: CircularProgressIndicator(),):ListView.builder(
      itemCount: data?.length ,
      itemBuilder:(context,index ){
        return ListTile(
       title: Text(data?[index]['name']),
       subtitle: Text(data?[index]['description']),
       );
      }
      ) ,
    );
  }
}