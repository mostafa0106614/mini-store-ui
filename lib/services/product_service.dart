import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/product.dart';

class ProductService {
  Future<List<Product>> getProducts() async {
    var url = Uri.https(
      'mini-store-api-ashen.vercel.app','/api/v1/products',
      {'featured': 'true', 'limit': '4'},
    );
    late Map<String , dynamic> jsonResponse ;
    List<Product> products;
    try{
    var response = await http.get(url);
    if (response.statusCode == 200){
     jsonResponse = jsonDecode(response.body);
     products = (jsonResponse['data']as List).map((item) => Product.fromJson(item)).toList();

    }
    else {
      throw Exception('Failed to load products');
    }
    } catch (exception){
      throw Exception('Request failed: ${exception}');
    }
    return products;
  }
}
