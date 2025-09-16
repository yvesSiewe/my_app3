

import 'package:flutter/material.dart';

class ExplorePage extends StatefulWidget {
  const ExplorePage({super.key});

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actionsPadding: EdgeInsets.all(10),
        centerTitle: true,
        title: Text(
          'Cheesy',
          style: TextStyle(
            color: Colors.orange,
            fontFamily: 'EduNS',
            fontSize: 30,
            fontWeight: FontWeight.w700
          ),
        ),
        actions: [
          Icon(Icons.notification_add_outlined)
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              child: Container(
                padding: EdgeInsets.all(5),
                height: MediaQuery.of(context).size.height*0.1,
                child: Text(
                  'Menu',
                  
                ),
              ))
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            SearchBar(
              leading: Icon(Icons.search_outlined),
              hintText: 'Search here',
            ),
            Row(

            )
          ],
        ),
        
      ),
    );
  }
}