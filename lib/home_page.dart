import 'package:flutter/material.dart';
import 'package:test1/product_details.dart';
import 'package:test1/services/product_service.dart';
import 'package:test1/models/product.dart';
class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => HomePageState();
}

class HomePageState extends State<HomePage> {


  List<Product> products = [];
  bool isLoading = true;
  String? errorMessage;
  @override
  void initState() {
    super.initState();
    loadProducts();

  }
  List<IconData> categoryIcons = [
    Icons.laptop,
    Icons.phone_android,
    Icons.electric_bike,
    Icons.card_giftcard,
  ];
  List<String> categoryNames = ["Laptops", "Phones", "Electric Bikes", "Gifts"];

  List<Map<String, dynamic>> product = [
    {
      "name": "ProBook 15",
      "description": "Powerful laptop with 15-inch display.",
      "price": "24,999 EGP",
      "imageUrl":
          "https://images.unsplash.com/photo-1496181133206-80ce9b88a853?w=500",
    },
    {
      "name": "Galaxy Smartphone",
      "description":
          "Modern smartphone with a stunning display and excellent camera.",
      "price": "12,499 EGP",
      "imageUrl":
          "https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=500",
    },
    {
      "name": "Urban E-Bike",
      "description":
          "Comfortable electric bike for daily commuting and city rides.",
      "price": "18,999 EGP",
      "imageUrl":
          "https://images.unsplash.com/photo-1571068316344-75bc76f77890?w=500",
    },
    {
      "name": "Premium Gift Box",
      "description": "Elegant gift box, perfect for special occasions.",
      "price": "799 EGP",
      "imageUrl":
          "https://images.unsplash.com/photo-1513201099705-a9746e1e201f?w=500",
    },
  ];
  @override
  Widget build(BuildContext context) {
    Widget emptySpace = SizedBox(height: 15);
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,
        iconSize: 40,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "."),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag), label: "."),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_2_outlined),
            label: ".",
          ),
        ],
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: ListView(
          children: [
            _buildSearchBar(),
            emptySpace,
            _buildCategoriesSection(),
            emptySpace,
            _buildBestSellingSection(),
          ],
        ),
      ),
    );
  }


  Future<void> loadProducts() async{
    try{
      var result = await ProductService().getProducts();
      setState(() {
        products = result;
        isLoading = false;
      });
    }
    catch (e){
      setState(() {
        errorMessage = e.toString();
        isLoading = false;

      });
    }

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
          height: 125,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: categoryNames.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(right: 5),
                child: _buildCategoriesCards(
                  categoryIcons[index],
                  categoryNames[index],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildCategoriesCards(IconData icon, String categoryName) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              height: 65,
              width: 65,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.grey[200],
              ),
              child: Icon(icon, size: 50),
            ),
            Text(categoryName, style: TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }

  Widget _buildBestSellingSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Best Selling",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),

        SizedBox(
          height: 300,

          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: product.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(right: 5),
                child: _buildBestSellingCard(
                  product[index]["name"],
                  product[index]["description"],
                  product[index]["price"],
                  product[index]["imageUrl"],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildBestSellingCard(
    String productName,
    String productDescription,
    String productPrice,
    String productImage,
  ) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetails(
              productName: productName,
              productPrice: productPrice,
              productDescription: productDescription,
            ),
          ),
        );
      },
      child: SizedBox(
        width: 170,
        height: 300,
        child: Card(
          color: Colors.white,
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                height: 160,
                width: 170,
                alignment: Alignment.center,

                child: Image.network(
                  productImage,
                  fit: BoxFit.cover,
                  width: 170,
                  height: 160,
                  alignment: Alignment.topCenter,
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.all(5.0),
                child: Text(productName, style: TextStyle(fontSize: 16)),
              ),

              Padding(
                padding: const EdgeInsets.all(5.0),
                child: Text(
                  productDescription,
                  style: TextStyle(fontSize: 10, color: Colors.grey),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.all(5.0),
                child: Text(
                  productPrice,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.orange,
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
