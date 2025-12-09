import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_2/Models/productModel.dart';
import 'package:http/http.dart' as http;

import '../Models/singleProductModel.dart';

class ProductController extends GetxController {

  @override
  Future<void>onInit ()async{
    getProduct();
  }
  final searchController = TextEditingController();
  RxList<ProductModel> productList = <ProductModel>[].obs;       // Full List
  RxList<ProductModel> filteredList = <ProductModel>[].obs;
  List<ProductModel>? productModel;
  SingleProductModel? singleProductModel;
  RxBool isLoading = false.obs;
  RxBool isShowSearch = false.obs;
  RxString searchText = "".obs;



  void toggleSearch() {
    isShowSearch.value = !isShowSearch.value;
    if (!isShowSearch.value) {
      searchController.clear();
      filteredList.value = productList; // reset filtered list
    }
  }


  Future<void> getProduct() async {
    isLoading(true);

    try {
      var url = Uri.parse("https://fakestoreapi.com/products");
      var response = await http.get(url);
      if (response.statusCode == 200) {
        productList.value = List<ProductModel>.from(
          jsonDecode(response.body).map((item) => ProductModel.fromJson(item)),
        );

        // Initially filteredList is full list
        filteredList.value = productList;

        isLoading(false);
        Get.snackbar("Success", "Products fetched successfully");
      } else {
        isLoading(false);
        Get.snackbar("Failed", "Failed to fetch products",
            backgroundColor: Colors.red);
      }
    } catch (e) {
      isLoading(false);
      Get.snackbar("Error", "Fetching error: ${e.toString()}",
          backgroundColor: Colors.red);
    }
  }


  void filterProduct(String query) {
    if (query.isEmpty) {
      filteredList.value = productList; // show all if search empty
    } else {
      filteredList.value = productList
          .where((item) =>
          item.title!.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
  }

  Future<SingleProductModel> getSingleProduct(int productId) async {
    isLoading(true);
    try {
      final url = Uri.parse("https://fakestoreapi.com/products/$productId");
      final response = await http.get(url);

      if (response.statusCode == 200) {
        return SingleProductModel.fromJson(jsonDecode(response.body));
      } else {
        throw Exception("Get product error: ${response.body}");
      }
    } finally {
      isLoading(false);
    }
  }


}
