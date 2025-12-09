import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Controller/productContorller.dart';
import '../Utils/Color.dart';
import '../Utils/Fonts.dart';

class ProductDetail extends StatefulWidget {
  final String productID;
  final String productName;

  const ProductDetail({
    Key? key,
    required this.productID,
    required this.productName,
  }) : super(key: key);

  @override
  State<ProductDetail> createState() => _ProductDetailState();
}

class _ProductDetailState extends State<ProductDetail> {
  final ProductController productController = Get.find<ProductController>();

  @override
  void initState() {
    super.initState();
    // fetch single product
    productController.getSingleProduct(int.parse(widget.productID));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryColor,
        title: Text(widget.productName),
        centerTitle: true,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(Icons.arrow_back, color: Colors.white),
        ),
      ),
      body: Obx(() {
        if (productController.isLoading.value) {
          return Center(
            child: CircularProgressIndicator(color: primaryColor),
          );
        }

        final product = productController.singleProductModel;
        if (product == null) {
          return Center(child: Text("Product not found"));
        }

        return SingleChildScrollView(
          padding: EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.network(product.image ?? "",
                  height: 200, width: double.infinity, fit: BoxFit.contain),
              SizedBox(height: 10),
              Text("Price - \$${product.price}",
                  style: TextStyle(fontFamily: primaryTextFont, fontSize: 18)),
              SizedBox(height: 5),
              Text("Category - ${product.category ?? "N/A"}",
                  style: TextStyle(fontFamily: primaryTextFont, fontSize: 15)),
              SizedBox(height: 5),
              Text("Rating - ${product.rating?.rate ?? 0}",
                  style: TextStyle(fontFamily: primaryTextFont, fontSize: 15)),
              SizedBox(height: 10),
              Text("Description",
                  style: TextStyle(
                      fontFamily: primaryTextFont,
                      fontSize: 15,
                      decoration: TextDecoration.underline)),
              Text(product.description ?? "",
                  style: TextStyle(fontFamily: primaryTextFont, fontSize: 13)),
              SizedBox(height: 20),
              Container(
                alignment: Alignment.center,
                height: 50,
                decoration: BoxDecoration(
                  color: primaryColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text("Add to Cart",
                    style: TextStyle(
                        fontFamily: primaryTextFont,
                        fontSize: 18,
                        color: Colors.white)),
              ),
            ],
          ),
        );
      }),
    );
  }
}
