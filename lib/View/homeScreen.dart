import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_2/View/productDetail.dart';
import '../Controller/productContorller.dart';
import '../Utils/CommonButton.dart';
import '../Utils/NormalAppbar.dart';
import '../Utils/SearchAppbar.dart';

import '../Utils/Color.dart';
import '../Utils/Fonts.dart';

class HomeScreen extends StatelessWidget {

  HomeScreen({super.key,});

  final productController = Get.put(ProductController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(60),
        child: Obx(() {
          return productController.isShowSearch.value
              ? searchAppBar(productController)
              : normalAppBar(productController);
        }),
      ),
      body: Obx(() {
        if (productController.isLoading.value) {
          return Center(child: CircularProgressIndicator(color: primaryColor));
        }

        if (productController.filteredList.isEmpty) {
          return Center(
            child: Text(
              "No products found",
              style: TextStyle(fontFamily: primaryTextFont),
            ),
          );
        }

        return Padding(
          padding: const EdgeInsets.all(10),
          child: GridView.builder(
            itemCount: productController.filteredList.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: .8,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
            ),
            itemBuilder: (context, index) {
              final product = productController.filteredList[index];
              

              return GestureDetector(
                onTap: () {
                  Get.to(() => ProductDetail(
                    productID: product.id.toString(),
                    productName: product.title ?? "No Title",
                  ));
                },
                child: Card(
                  elevation: 10,
                  color: CardColor,
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Column(
                      children: [
                        Expanded(
                          child: Image.network(
                            product.image ?? "",
                            fit: BoxFit.contain,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          product.title ?? "No Title",
                          style: TextStyle(fontFamily: secondaryTextFont),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text("Price - \$${product.price ?? 0}"),
                        SizedBox(height: 5),
                        CommonButton(child: Text("Add to cart"), onTap: () {}),
                      ],
                    ),
                  ),
                ),
              );

            },
          ),
        );
      }),
    );
  }
}
