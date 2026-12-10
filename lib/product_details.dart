import 'package:flutter/material.dart';

class ProductDetails extends StatefulWidget {
  final String productName;
  final String productPrice;
  final String productDescription;
  const ProductDetails({
    super.key,
    required this.productName,
    required this.productPrice,
    required this.productDescription,
  });
  @override
  State<ProductDetails> createState() => ProductDetailsState();
}

class ProductDetailsState extends State<ProductDetails> {
  int currentImagePage = 0;
  Map<String, List<String>> productImage = {
    "ProBook 15": [
      "https://images.unsplash.com/photo-1496181133206-80ce9b88a853?w=500",
      "https://images.unsplash.com/photo-1588872657578-7efd1f1555ed?w=500",
      "https://images.unsplash.com/photo-1593642632823-8f785ba67e45?w=500",
    ],
    "Galaxy Smartphone": [
      "https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=500",
      "https://images.unsplash.com/photo-1592899677977-9c10ca588bbd?w=500",
      "https://images.unsplash.com/photo-1598327105666-5b89351aff97?w=500",
    ],
    "Urban E-Bike": [
      "https://images.unsplash.com/photo-1571068316344-75bc76f77890?w=500",
      "https://images.unsplash.com/photo-1558981806-ec527fa84c39?w=500",
      "https://images.unsplash.com/photo-1485965120184-e220f721d03e?w=500",
    ],
    "Premium Gift Box": [
      "https://images.unsplash.com/photo-1513201099705-a9746e1e201f?w=500",
      "https://images.unsplash.com/photo-1549465220-1a8b9238cd48?w=500",
      "https://images.unsplash.com/photo-1513883049090-d0b7439799bf?w=500",
    ],
  };
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actionsPadding: EdgeInsets.only(right: 10),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.list_sharp, size: 35)),
        ],
        centerTitle: true,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.store, color: Colors.black),
            SizedBox(width: 10),
            Text("Mini", style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(width: 10),
            Text(
              "Store",
              style: TextStyle(
                color: Colors.orange,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildPageView(),
            SizedBox(height: 10),
            _buildProductDetails(),
            SizedBox(height: 10),
            _buildAddToCartButton()
          ],
        ),
      ),
    );
  }

  Widget _buildPageView() {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(10),

          height: 400,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: PageView(

              onPageChanged: (index) {
                setState(() {
                  currentImagePage = index;
                });
              },
              children: productImage[widget.productName]!
                  .map((image) => Image.network(image, fit: BoxFit.cover))
                  .toList(),
            ),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: currentImagePage == 0 ? 15 : 10,
              width: currentImagePage == 0 ? 15 : 10,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: currentImagePage == 0 ? Colors.orange : Colors.grey,
              ),
            ),
            SizedBox(width: 15),

            Container(
              height: currentImagePage == 1 ? 15 : 10,
              width: currentImagePage == 1 ? 15 : 10,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: currentImagePage == 1 ? Colors.orange : Colors.grey,
              ),
            ),
            SizedBox(width: 15),
            Container(
              height: currentImagePage == 2 ? 15 : 10,
              width: currentImagePage == 2 ? 15 : 10,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: currentImagePage == 2 ? Colors.orange : Colors.grey,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildProductDetails() {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                widget.productName,
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
              Text(
                widget.productPrice,
                style: TextStyle(fontSize: 25,color: Colors.orange ,fontWeight: FontWeight.bold),
              ),
            ],
          ),
          SizedBox(height: 10,),

          Text(
            "About Product:",
            style: TextStyle(fontSize: 20 ),
            textAlign: TextAlign.start,

          ),
          SizedBox(height: 10,),
          Padding(
            padding: const EdgeInsets.only(left: 15),
            child: Text(
              widget.productDescription,
              style: TextStyle(fontSize: 14, color: Colors.grey[700] , height: 1.5),

            ),
          ),
        ],
      ),
    );
  }
  Widget _buildAddToCartButton(){
    return MaterialButton(onPressed: (){},
    color: Colors.black,
      height: 50,
      minWidth: 200,
      child: Text("Add To Cart" , style: TextStyle(color: Colors.white),),
    );
  }
}
