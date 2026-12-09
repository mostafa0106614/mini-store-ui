import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => HomePageState();
}

class HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 0, vertical: 20),
     child: ListView(
       children: [
         _buildSearchBar()
       ],
     ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: TextField(
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none
          ),

          hintText: "search",
          fillColor: Colors.grey[200],
          filled: true,
          prefixIcon: Icon(Icons.search , size: 30,),
          suffixIcon: Icon(Icons.list , size: 30,),
        ),
      ),
    );
  }
}
