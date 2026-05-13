

import 'package:flutter/material.dart';
import 'package:gym_app/Pages/home.dart';

class BookAppointment extends StatefulWidget {
  const BookAppointment({super.key});

  @override
  State<BookAppointment> createState() => _BookAppointmentState();
}

class _BookAppointmentState extends State<BookAppointment> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
    
    appBar: AppBar(
      title: Text('Book appointment'),
      backgroundColor: Colors.lime,
      
    ),
    drawer: Drawer(
      backgroundColor: Colors.white,
      child: ListView(  
        children: [
              Row(
                children: [
                  Text('pvp match', style: TextStyle(fontWeight: FontWeight.bold),),
                ],
              ),

              SizedBox(width: 10,),
              
              Row(
                children: [
                  Text('personal trainer',
                  style: TextStyle(fontWeight: FontWeight.bold ),),
                ],
              ), 
            
        
        ListTile(title: Text('book now'), 
        leading: Icon(Icons.event), iconColor: Colors.black,),  
        ElevatedButton(onPressed: (){
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context)=> Home())
            );
        }, 

        child:Text('book now')),
        ],
      )
    ),
    );
    
  }
}