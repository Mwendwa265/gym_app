import 'package:flutter/material.dart';
import 'package:gym_app/Pages/communites.dart';
import 'package:gym_app/Pages/nutrition.dart';
import 'package:gym_app/Pages/trainer.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int currentIndex = 0; // this enables us to  keep track of users pages
  final List<Widget> pages =[HomeContent() , Nutrition() , Trainer() ,Communites() ];
   //this enables us to track which page a user is in
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 75, 73, 73),
        title: Text('Home'),
        centerTitle: true,
      ),
      drawer: Drawer(
        backgroundColor: Colors.white,
        child: ListView(
          padding:EdgeInsets.only(top: 0) ,
          children: [

            Column(
              children: [
                
                   Row(
                    children: [
                      Icon(Icons.person_2),
                      Text('Joel'),
                    ],
                  ),
                

                Row(
                  children: [
                    Icon(Icons.star_border_sharp),
                    Text('Ratings'),
                  ],
                ),

              ],
              ),
          ListTile( title: Text('Our gym locations'),
          leading: Icon(Icons.location_on , color: const Color.fromARGB(255, 16, 16, 16),),) ,
          ListTile( title: Text('Opening time'),
          leading: Icon(Icons.access_time , color: const Color.fromARGB(255, 16, 16, 16),),) ,
          ListTile( title: Text('Profile'),
          leading: Icon(Icons.person , color: const Color.fromARGB(255, 16, 16, 16),),) ,
          ListTile( title: Text('New'),
          leading: Icon(Icons.campaign , color: const Color.fromARGB(255, 16, 16, 16), ),) ,
          ListTile( title: Text('Settings'),
          leading: Icon(Icons.settings , color: const Color.fromARGB(255, 16, 16, 16),),) ,
          ListTile( title: Text('Logout'),
          leading: Icon(Icons.logout , color: Colors.red,),) ,
          
          ],
        ),
      ),
        body: pages[currentIndex],
        bottomNavigationBar: NavigationBar(
          selectedIndex: currentIndex,
        onDestinationSelected: (index) => setState(() {
          currentIndex = index;
        }) ,
        destinations: [
        NavigationDestination(icon: Icon(Icons.home) , label:'home'),
        NavigationDestination(icon: Icon(Icons.local_dining_sharp) , label:'nutrition'),
        NavigationDestination(icon: Icon(Icons.add), label:'add traininig'),
        NavigationDestination(icon: Icon(Icons.fitness_center), label:'training'),
      ]  ),
    );
  }
}
class HomeContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(8),
      children: [
        Image.asset('assets/images/land1.jpg'),
        // Image.asset('assets/images/land2.jpg'),
        // Image.asset('assets/images/News3.jpg'),
        // add more images as needed
      ],
    );
  }
}