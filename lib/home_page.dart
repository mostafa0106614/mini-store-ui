import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => HomePageState();
}

class HomePageState extends State<HomePage> {
 List<IconData> categoryIcons = [Icons.laptop , Icons.phone_android , Icons.electric_bike , Icons.card_giftcard];
 List<String> categoryNames = ["Laptops" , "Phones" , "Electric Bikes" , "Gifts"];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: ListView(
          children: [_buildSearchBar(), _buildCategoriesSection(),],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: TextField(
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),

          hintText: "search",
          fillColor: Colors.grey[200],
          filled: true,
          prefixIcon: Icon(Icons.search, size: 30),
          suffixIcon: Icon(Icons.list, size: 30),
        ),
      ),
    );
  }

  Widget _buildCategoriesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Categories",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        SizedBox(
          height: 130,
          child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: categoryNames.length,
              itemBuilder:(context , index){
               return Padding(
                 padding: const EdgeInsets.only(right: 5),
                 child: _buildCategoriesCards(categoryIcons[index], categoryNames[index]),
               );
              }),
        ),
      ],
    );
  }

  Widget _buildCategoriesCards(IconData icon , String categoryName) {
    return SizedBox(
      child: Card(

        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                height: 80,
                width: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.grey[200],
                ),
                child: Icon(icon , size: 60,),
              ),

              Text(categoryName , style: TextStyle(fontSize: 18),)

            ],
          ),
        ),
      ),
    );
  }
}
